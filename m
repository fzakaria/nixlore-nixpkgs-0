From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Mon, 07 Dec 2026 00:22:28 +0000
Message-ID: <583203.c7467864716@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-7467864716
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was running into a `bad_certificate` issue myself as well when i was attempting to set up iwd + NetworkManager; apparently, in the midst of my troubleshooting, i found out that my prviate key file also had a certificate bundled in it:
```
$ openssl pkcs12 -in /run/agenix/eduroam-privatekey -info -noout
MAC: sha256, Iteration 2048
MAC length: 32, salt length: 16
PKCS7 Encrypted data: PBES2, PBKDF2, AES-256-CBC, Iteration 2048, PRF hmacWithSHA256
Certificate bag
PKCS7 Data
Shrouded Keybag: PBES2, PBKDF2, AES-256-CBC, Iteration 2048, PRF hmacWithSHA256
```
originally, i had this setup for `eduroam.8021x` in iwd, which was failing:
```
[Security]
EAP-Method=TLS
EAP-Identity=<my eap identity>
EAP-TLS-CACert=/run/agenix/eduroam-cacert
EAP-TLS-ClientCert=/run/agenix/eduroam-clientcert
EAP-TLS-ClientKey=/run/agenix/eduroam-privatekey
EAP-TLS-ClientKeyPassphrase=<my client key passphare>
EAP-TLS-ServerDomainMask=<my eap domain>
```
```
Dec 06 15:51:04 breve iwd[1742]: event: connect-info, ssid: eduroam, bss: 54:f0:b1:e3:89:11, signal: -80, load: 0/255
Dec 06 15:51:04 breve iwd[1742]: event: roam-scan,
Dec 06 15:51:06 breve iwd[1742]: event: roam-info, bss: 54:f0:b1:e3:88:f1, signal: -67, load: 0/255
Dec 06 15:51:06 breve iwd[1742]: event: state, old: connecting (auto), new: roaming
Dec 06 15:51:06 breve iwd[1742]: EAP server tried method 25 while client was configured for method 13
Dec 06 15:51:07 breve iwd[1742]: TLS: Tunnel has disconnected with alert: bad_certificate
Dec 06 15:51:08 breve iwd[1742]: EAP completed with eapFail
Dec 06 15:51:08 breve iwd[1742]: 4-Way handshake failed for ifindex: 2, reason: 23
```
removing `EAP-TLS-ClientCert` and replacing `EAP-TLS-ClientKey` with `EAP-TLS-ClientKeyBundle` as such fixed it for me:
```
[Security]
EAP-Method=TLS
EAP-Identity=<my eap identity>
EAP-TLS-CACert=/run/agenix/eduroam-cacert
EAP-TLS-ClientKeyBundle=/run/agenix/eduroam-privatekey
EAP-TLS-ClientKeyPassphrase=<my client key passphare>
EAP-TLS-ServerDomainMask=<my eap domain>
```
```
Dec 06 16:08:58 breve iwd[8019]: event: connect-info, ssid: eduroam, bss: 54:f0:b1:e3:89:11, signal: -79, load: 0/255
Dec 06 16:08:58 breve iwd[8019]: event: state, old: autoconnect_quick, new: connecting (auto)
Dec 06 16:08:58 breve iwd[8019]: EAP server tried method 25 while client was configured for method 13
Dec 06 16:08:58 breve iwd[8019]: EAP completed with eapSuccess
```
i'm not yet sure how to replicate this setup but managed by networkmanager instead; still working it out and will edit this comment if i do so
