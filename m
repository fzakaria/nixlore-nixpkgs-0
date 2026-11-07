From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Sat, 07 Nov 2026 17:28:52 +0000
Message-ID: <583203.c6710672021@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6710672021
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iwd selects a different cipher suite than openssl? is this normal?

in the supplicant logs, openssl says `Nov 07 16:00:17 probook wpa_supplicant[1155]: OpenSSL: Server selected cipher suite 0xc030`
 which is `TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384`

whereas iwd negoatiates `TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA`.
in fact, the iwd logs specifically say the key type is incompatible with gcm_sha384 - 
`Nov 07 15:16:03 probook iwd[1078]: TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type incompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384's signature algorithm`
