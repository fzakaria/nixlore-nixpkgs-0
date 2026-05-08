From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] ac-library: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:36 +0000
Message-ID: <518115.patch.e9f31e6dee00@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/e9f31e6dee00878d799f11ac24ab08c4acc6d32e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ac-library/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
index bdbb3e5d2355..cc804ef6fb92 100644
--- a/pkgs/by-name/ac/ac-library/package.nix
+++ b/pkgs/by-name/ac/ac-library/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   lib,
   python3,
+  python3Packages,
   nix-update-script,
   cmake,
 }:
@@ -29,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  buildInputs = [
+  nativeBuildInputs = [
     python3
   ];
 
   nativeInstallCheckInputs = [
-    python3.pkgs.pytest
+    python3Packages.pytest
     cmake
   ];
 
