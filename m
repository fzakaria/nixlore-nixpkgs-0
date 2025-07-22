From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/55] nixos/nghttpx: add python, openssl to `path`
Date: Tue, 22 Jul 2025 00:26:18 +0000
Message-ID: <427277.patch.00c31879fdef@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/00c31879fdefd4f075c3aab9bbb89acb871807c0
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid logs like this:

```
nghttpx-start[844]: /usr/bin/env: ‘python’: No such file or directory
nghttpx-start[842]: 2023-01-12T02:01:51.382Z 839 839 91150668 WARN (shrpx_connection_handler.cc:613) ocsp query command for /etc/awake/sslkeys/server.crt failed: error=0, rstatus=0x7f00, status=127
```

Or this:
```
nghttpx-start[904]: failed to invoke ['openssl', 'version']:[Errno 2] No such file or directory: 'openssl'
```

It seems necessary in the ocsp script and would benefit from
`patchShebangs` in the nghttp2 derivation itself, but I am hesitant to
add python as a buildInput to such a fundamental package.
---
 nixos/modules/services/networking/nghttpx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/nghttpx/default.nix b/nixos/modules/services/networking/nghttpx/default.nix
index cb7d9ea21b26..72648dbc68cd 100644
--- a/nixos/modules/services/networking/nghttpx/default.nix
+++ b/nixos/modules/services/networking/nghttpx/default.nix
@@ -121,6 +121,7 @@ in
 
     systemd.services = {
       nghttpx = {
+        path = [ pkgs.python3 pkgs.openssl.bin ];
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
         script = ''
