(define-map guestbook
  { user: principal }
  { message: (string-ascii 50) }
)

(define-public (sign (message (string-ascii 50)))
  (begin
    (map-set guestbook { user: tx-sender } { message: message })
    (ok "Signed")
  )
)

(define-read-only (read-message (user principal))
  (map-get? guestbook { user: user })
)
