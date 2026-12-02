From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] isabelle: 2025-2 -> 2026
Date: Wed, 02 Dec 2026 22:02:45 +0000
Message-ID: <596822.patch.98af543d4463@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/98af543d44634b65bb542e442f43a769c7b5d67c
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan van Brügge <supermanitu@gmail.com>
Co-authored-by: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 pkgs/by-name/is/isabelle/package.nix | 66 ++++++++++++++++++----------
 1 file changed, 43 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0322f00c67af..5628a128c56f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   callPackage,
   fetchurl,
+  fetchpatch,
   fetchFromGitHub,
+  gcc14Stdenv,
   coreutils,
   net-tools,
   openjdk25,
@@ -24,23 +26,11 @@
   symlinkJoin,
   electron,
   writableTmpDirAsHomeHook,
-  patchelf,
 }:
 
 let
   java = openjdk25;
 
-  #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
-  patchelf' = patchelf.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      version = "0.15.2";
-      src = fetchurl {
-        url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-        hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
-      };
-    }
-  );
-
   platforms = {
     x86_64-linux = "x86_64-linux";
     aarch64-linux = "arm64-linux";
@@ -74,11 +64,37 @@ let
     '';
   };
 
-  vampire' = vampire.override {
-    enableZ3 = false;
-  };
-
-  cvc5' = cvc5.overrideAttrs {
+  # Isabelle uses a branch of vampire that is not in the normal release line
+  # that adds support for higher order goals
+  vampireStdenv = if stdenv.hostPlatform.isLinux then gcc14Stdenv else stdenv;
+  vampire' =
+    (vampire.override {
+      stdenv = vampireStdenv;
+      enableZ3 = false;
+    }).overrideAttrs
+      (old: {
+        pname = "vampire-for-isabelle";
+        version = "4.8";
+
+        src = fetchFromGitHub {
+          owner = "vprover";
+          repo = "vampire";
+          tag = "v4.8HO4Sledgahammer";
+          hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
+        };
+
+        patches = [ ./vampire-add-install-directive.patch ];
+
+        postInstall = ''
+          mv $out/bin/vampire_rel $out/bin/vampire
+        '';
+
+        cmakeFlags = old.cmakeFlags ++ [
+          (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
+        ];
+      });
+
+  cvc5' = cvc5.overrideAttrs (old: {
     version = "1.3.4";
     src = fetchFromGitHub {
       owner = "cvc5";
@@ -86,7 +102,13 @@ let
       tag = "cvc5-1.3.4";
       hash = "sha256-PZcOArSTyJzyd2DKT8K0aFC4RlVXgTCnkoU0f08KPfY=";
     };
-  };
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
+        hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
+      })
+    ];
+  });
 
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -113,7 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
       };
 
   nativeBuildInputs = [
-    patchelf'
     java
     copyDesktopItems
     writableTmpDirAsHomeHook
@@ -142,9 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.dirname}${lib.optionalString stdenv.hostPlatform.isDarwin ".app"}";
 
-  # The z3 version isabelle uses is only built for x86_64
-  # even though it can work on apple-silicon with rosetta, leave this up to the user
-  doCheck = stdenv.hostPlatform.isx86_64;
+  # The z3 version isabelle uses is built for x86_64 and macOS
+  doCheck = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isDarwin;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
   postUnpack = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -283,7 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # icon
     mkdir -p "$out/share/icons/hicolor/isabelle/apps"
-    cp "$out/share/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+    cp "$out/${finalAttrs.passthru.homeDir}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
 
     runHook postInstall
   '';
