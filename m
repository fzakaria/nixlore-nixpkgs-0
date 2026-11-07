From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedistar: add missing `sqlite` dependency
Date: Sat, 07 Nov 2026 22:22:09 +0000
Message-ID: <584720.patch.cb4d1c9fed95@nixpkgs.nixlore.dev>
In-Reply-To: <584720@nixpkgs.nixlore.dev>
References: <584720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584720/commits/cb4d1c9fed959c52a025d7e86660d56e62fe6da2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build on `master` fails as
https://hydra.nixos.org/build/352366732:

```
...ld.bfd: cannot find -lsqlite3: No such file or directory
```

ZHF: #584347
---
 pkgs/by-name/fe/fedistar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
index 7105d9838a20..64e8d259102d 100644
--- a/pkgs/by-name/fe/fedistar/package.nix
+++ b/pkgs/by-name/fe/fedistar/package.nix
@@ -16,6 +16,7 @@
   glib-networking,
   webkitgtk_4_1,
   openssl,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -54,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
     glib-networking
