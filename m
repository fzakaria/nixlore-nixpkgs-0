From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 15:20:30 +0000
Message-ID: <583203.c6634464239@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6634464239
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `ControlPortOverNL80211` and some iwmon-sniffing, I found out that my iwd is sending a shorter handshake message (only on kernel 7.3), with fewer cipher suites.

I also just discovered that setting the environment variable `IWD_TLS_DEBUG=1` produces debug messages at relevant places. It might help to make sure whether we're experiencing the same issue here.

For the reference, here's what my failure on kernel 7.3+ looks like:
```
Nov 04 14:41:41 toporiame iwd[1587]: event: connect-info, ssid: eduroam, bss: 94:64:24:50:f1:f2, signal: -60, load: 3/255
Nov 04 14:41:41 toporiame iwd[1587]: event: state, old: autoconnect_full, new: connecting
Nov 04 14:41:41 toporiame kernel: wlan0: authenticate with 94:64:24:50:f1:f2 (local address=22:74:d7:ac:80:a6)
Nov 04 14:41:41 toporiame kernel: wlan0: send auth to 94:64:24:50:f1:f2 (try 1/3)
Nov 04 14:41:41 toporiame kernel: wlan0: authenticated
Nov 04 14:41:41 toporiame kernel: wlan0: associate with 94:64:24:50:f1:f2 (try 1/3)
Nov 04 14:41:41 toporiame kernel: wlan0: RX AssocResp from 94:64:24:50:f1:f2 (capab=0x1011 status=0 aid=2)
Nov 04 14:41:41 toporiame kernel: wlan0: associated
Nov 04 14:41:41 toporiame kernel: wlan0: Limiting TX power to 23 (23 - 0) dBm as advertised by 94:64:24:50:f1:f2
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA's signature algorithm
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA's signature algorithm
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_DHE_RSA_WITH_AES_256_GCM_SHA384's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_DHE_RSA_WITH_AES_128_GCM_SHA256's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_RSA_WITH_AES_256_GCM_SHA384's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Cipher suite TLS_RSA_WITH_AES_128_GCM_SHA256's AEAD cipher algorithm not supported by the kernel
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA's signature algorithm
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_tx_handshake:1244 Sending a TLS_CLIENT_HELLO of 110 bytes
Nov 04 14:41:41 toporiame iwd[1587]: TLS: l_tls_start:3610 New state TLS_HANDSHAKE_WAIT_HELLO
Nov 04 14:41:41 toporiame iwd[1587]: EAP completed with eapFail
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START
Nov 04 14:41:41 toporiame iwd[1587]: TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START
Nov 04 14:41:41 toporiame iwd[1587]: 4-Way handshake failed for ifindex: 2, reason: 23
Nov 04 14:41:41 toporiame kernel: wlan0: deauthenticating from 94:64:24:50:f1:f2 by local choice (Reason: 23=IEEE8021X_FAILED)
Nov 04 14:41:41 toporiame iwd[1587]: event: connect-failed, reason: 23
Nov 04 14:41:41 toporiame iwd[1587]: event: state, old: connecting, new: disconnected
```

In comparison, a successful connection on 7.2 looks like:
```
Nov 04 14:47:21 toporiame iwd[1447]: event: connect-info, ssid: eduroam, bss: 94:64:24:50:f1:f2, signal: -62, load: 3/255
Nov 04 14:47:21 toporiame iwd[1447]: event: state, old: autoconnect_full, new: connecting
Nov 04 14:47:21 toporiame kernel: wlan0: authenticate with 94:64:24:50:f1:f2 (local address=22:74:d7:ac:80:a6)
Nov 04 14:47:21 toporiame kernel: wlan0: send auth to 94:64:24:50:f1:f2 (try 1/3)
Nov 04 14:47:21 toporiame kernel: wlan0: authenticated
Nov 04 14:47:21 toporiame kernel: wlan0: associate with 94:64:24:50:f1:f2 (try 1/3)
Nov 04 14:47:21 toporiame kernel: wlan0: RX AssocResp from 94:64:24:50:f1:f2 (capab=0x1011 status=0 aid=3)
Nov 04 14:47:21 toporiame kernel: wlan0: associated
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA's signature algorithm
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA's signature algorithm
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384's signature algorithm
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256's signature algorithm
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA's signature algorithm
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_tx_handshake:1244 Sending a TLS_CLIENT_HELLO of 122 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: l_tls_start:3610 New state TLS_HANDSHAKE_WAIT_HELLO
Nov 04 14:47:21 toporiame kernel: wlan0: Limiting TX power to 23 (23 - 0) dBm as advertised by 94:64:24:50:f1:f2
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_SERVER_HELLO of 77 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_server_hello:2419 Negotiated TLS 1.2
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_server_hello:2455 Negotiated TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_server_hello:2466 Negotiated CompressionMethod.null
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_server_hello:2492 New state TLS_HANDSHAKE_WAIT_CERTIFICATE
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_CERTIFICATE of 4717 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_certificate:2562 Peer certchain written to /tmp/iwd-tls-debug-server-cert.pem
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_certificate:2666 New state TLS_HANDSHAKE_WAIT_KEY_EXCHANGE
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_SERVER_KEY_EXCHANGE of 329 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3172 New state TLS_HANDSHAKE_WAIT_HELLO_DONE
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_ecdhe_server_key_xchg:608 Negotiated secp256r1
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_rsa_verify:240 Peer signature verified
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_ecdhe_server_key_xchg:662 New state TLS_HANDSHAKE_WAIT_HELLO_DONE
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_CERTIFICATE_REQUEST of 120 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_SERVER_HELLO_DONE of 0 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_tx_handshake:1244 Sending a TLS_CERTIFICATE of 1528 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_tx_handshake:1244 Sending a TLS_CLIENT_KEY_EXCHANGE of 66 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_tx_handshake:1244 Sending a TLS_CERTIFICATE_VERIFY of 260 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_tx_handshake:1244 Sending a TLS_FINISHED of 12 bytes
Nov 04 14:47:21 toporiame iwd[1447]: TLS: tls_handle_server_hello_done:2782 New state TLS_HANDSHAKE_WAIT_CHANGE_CIPHER_SPEC
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_handle_message:3449 New state TLS_HANDSHAKE_WAIT_FINISHED
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_handle_handshake:3074 Handling a TLS_FINISHED of 12 bytes
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_finished:3032 Saving new session aceb973c717b02b8ad67535036c3bfda38afcc4e9e78524e683004c886d08551 to cache
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_finished:3047 New state TLS_HANDSHAKE_DONE
Nov 04 14:47:22 toporiame iwd[1447]: EAP completed with eapSuccess
Nov 04 14:47:22 toporiame iwd[1447]: TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START
Nov 04 14:47:22 toporiame iwd[1447]: event: state, old: connecting, new: connected
