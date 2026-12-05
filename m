From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socat: enable strictDeps, enable structuredAttrs, modernize
Date: Sat, 05 Dec 2026 15:49:29 +0000
Message-ID: <597984.patch.066e1800e5fa@nixpkgs.nixlore.dev>
In-Reply-To: <597984@nixpkgs.nixlore.dev>
References: <597984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597984/commits/066e1800e5fa5c8431a0468b1f3c7febcc37e535
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socat/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
index 899229ad33d1..31b7d228a650 100644
--- a/pkgs/by-name/so/socat/package.nix
+++ b/pkgs/by-name/so/socat/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   net-tools,
+  bashNonInteractive,
   openssl,
   readline,
   stdenv,
@@ -9,20 +10,20 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "socat";
   version = "1.8.1.3";
 
   src = fetchurl {
-    url = "http://www.dest-unreach.org/socat/download/socat-${version}.tar.bz2";
+    url = "http://www.dest-unreach.org/socat/download/socat-${finalAttrs.version}.tar.bz2";
     hash = "sha256-JbxkdikrLmFCIJicd7C2/Kh7slJdl0ezGmY5sftgJBg=";
   };
 
   postPatch = ''
     patchShebangs test.sh
     substituteInPlace test.sh \
-      --replace /bin/rm rm \
-      --replace /sbin/ifconfig ifconfig
+      --replace-fail /bin/rm rm \
+      --replace-fail /sbin/ifconfig ifconfig
   '';
 
   configureFlags =
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     ];
 
   buildInputs = [
+    bashNonInteractive
     openssl
     readline
   ];
@@ -50,6 +52,9 @@ stdenv.mkDerivation rec {
     musl = buildPackages.pkgsMusl.socat;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Utility for bidirectional data transfer between two independent data channels";
     homepage = "http://www.dest-unreach.org/socat/";
@@ -58,4 +63,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ ryan4yin ];
     mainProgram = "socat";
   };
-}
+})
