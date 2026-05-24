From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickwit.tests: drop deleted test reference
Date: Sun, 24 May 2026 12:02:55 +0000
Message-ID: <523603.patch.251367f7345a@nixpkgs.nixlore.dev>
In-Reply-To: <523603@nixpkgs.nixlore.dev>
References: <523603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523603/commits/251367f7345a15d602a3fbbf7d346889fe734e13
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix-instantiate -A quickwit.tests
error:
       … while evaluating the attribute 'syslog-quickwit'
         at pkgs/by-name/qu/quickwit/package.nix:112:35:
          111|       inherit (nixosTests) quickwit;
          112|       inherit (nixosTests.vector) syslog-quickwit;
             |                                   ^
          113|     };

       error: attribute 'syslog-quickwit' missing
       at pkgs/by-name/qu/quickwit/package.nix:112:35:
          111|       inherit (nixosTests) quickwit;
          112|       inherit (nixosTests.vector) syslog-quickwit;
             |                                   ^
          113|     };
```
---
 pkgs/by-name/qu/quickwit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index c1257f83f1d1..7f1b7787a06e 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -109,7 +109,6 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     tests = {
       inherit (nixosTests) quickwit;
-      inherit (nixosTests.vector) syslog-quickwit;
     };
     updateScript = nix-update-script { };
   };
