From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] form: switch from fetchurl to fetchFromGitHub
Date: Wed, 20 Aug 2025 20:59:15 +0000
Message-ID: <435394.patch.eff9933eedc9@nixpkgs.nixlore.dev>
In-Reply-To: <435394@nixpkgs.nixlore.dev>
References: <435394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435394/commits/eff9933eedc988bfd775fc6f90a1c90951e57792
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/form/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fo/form/package.nix b/pkgs/by-name/fo/form/package.nix
index 93521daca0f4..36d09be0dc50 100644
--- a/pkgs/by-name/fo/form/package.nix
+++ b/pkgs/by-name/fo/form/package.nix
@@ -1,21 +1,27 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   gmp,
   zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   version = "4.3.1";
   pname = "form";
 
-  # This tarball is released by author, it is not downloaded from tag, so can't use fetchFromGitHub
-  src = fetchurl {
-    url = "https://github.com/vermaseren/form/releases/download/v4.3.1/form-4.3.1.tar.gz";
-    sha256 = "sha256-8fUS3DT+m71rGfLf7wX8uZEt+0PINop1t5bsRy7ou84=";
+  src = fetchFromGitHub {
+    owner = "form-dev";
+    repo = "form";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZWpfPeTekHEALqXVF/nLkcNsrkt17AKm2B/uydUBfvo=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   buildInputs = [
     gmp
     zlib
@@ -28,4 +34,4 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.veprbl ];
     platforms = platforms.unix;
   };
-}
+})
