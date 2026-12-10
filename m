From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] superscs: fix cross
Date: Thu, 10 Dec 2026 11:41:25 +0000
Message-ID: <600304.patch.a3289825cc41@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/a3289825cc41d695391bb875e071440d539b24fa
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix:
```
$ nix build .#pkgsCross.aarch64-multiplatform.superscs
> /nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash: line 1: ar: command not found```
---
 pkgs/by-name/su/superscs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superscs/package.nix b/pkgs/by-name/su/superscs/package.nix
index 7bce24bc5bea..3cca5483a7c3 100644
--- a/pkgs/by-name/su/superscs/package.nix
+++ b/pkgs/by-name/su/superscs/package.nix
@@ -34,7 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    "AR=${stdenv.cc.targetPrefix}ar"
+  ];
 
   doCheck = true;
 
