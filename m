From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_ocamlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Tue, 26 May 2026 14:22:43 +0000
Message-ID: <524459.patch.c52cb8ad5790@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459/commits/c52cb8ad5790b22713d924db4dbd85c1f85f1fd8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio/default.nix | 15 ++++++++++-----
 pkgs/development/ocaml-modules/eio/linux.nix   |  4 ++++
 pkgs/development/ocaml-modules/eio/main.nix    |  3 +++
 pkgs/development/ocaml-modules/eio/posix.nix   |  4 ++--
 4 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
index 97030531897d..c54dfe309598 100644
--- a/pkgs/development/ocaml-modules/eio/default.nix
+++ b/pkgs/development/ocaml-modules/eio/default.nix
@@ -3,12 +3,13 @@
   ocaml,
   version ?
     if lib.versionAtLeast ocaml.version "5.2" then
-      "1.3"
+      "1.4"
     else if lib.versionAtLeast ocaml.version "5.1" then
       "1.2"
     else
       "0.12",
   buildDunePackage,
+  dune-configurator,
   bigstringaf,
   cstruct,
   domain-local-await,
@@ -35,14 +36,14 @@ let
         minimalOCamlVersion = "5.1";
         hash = "sha256-N5LpEr2NSUuy449zCBgl5NISsZcM8sHxspZsqp/WvEA=";
       };
-      "1.3" = {
+      "1.4" = {
         minimalOCamlVersion = "5.2";
-        hash = "sha256-jtXBPmaJ8xyF3KXxJ2LYS4zABCp7B9PkZN9utLcrPfw=";
+        hash = "sha256-uhGtSG9JITDbtIbys73EkFZD8QAWgG3fhumjTkNGqqU=";
       };
     }
     ."${version}";
 in
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "eio";
   inherit version;
   inherit (param) minimalOCamlVersion;
@@ -52,6 +53,8 @@ buildDunePackage {
     inherit (param) hash;
   };
 
+  buildInputs = lib.optional (lib.versionAtLeast finalAttrs.version "1.4") dune-configurator;
+
   propagatedBuildInputs = [
     bigstringaf
     cstruct
@@ -74,6 +77,8 @@ buildDunePackage {
     mdx.bin
   ];
 
+  doCheck = true;
+
   meta = {
     homepage = "https://github.com/ocaml-multicore/eio";
     changelog = "https://github.com/ocaml-multicore/eio/raw/v${version}/CHANGES.md";
@@ -81,4 +86,4 @@ buildDunePackage {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ toastal ];
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/eio/linux.nix b/pkgs/development/ocaml-modules/eio/linux.nix
index 09e840ffecf5..89d8b5efb2d1 100644
--- a/pkgs/development/ocaml-modules/eio/linux.nix
+++ b/pkgs/development/ocaml-modules/eio/linux.nix
@@ -1,5 +1,7 @@
 {
+  lib,
   buildDunePackage,
+  dune-configurator,
   eio,
   fmt,
   logs,
@@ -19,6 +21,8 @@ buildDunePackage {
 
   dontStrip = true;
 
+  buildInputs = lib.optional (lib.versionAtLeast eio.version "1.4") dune-configurator;
+
   propagatedBuildInputs = [
     eio
     fmt
diff --git a/pkgs/development/ocaml-modules/eio/main.nix b/pkgs/development/ocaml-modules/eio/main.nix
index 86d79e5d6cda..d60f178d6859 100644
--- a/pkgs/development/ocaml-modules/eio/main.nix
+++ b/pkgs/development/ocaml-modules/eio/main.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildDunePackage,
+  dune-configurator,
   eio,
   eio_posix,
   eio_linux,
@@ -20,6 +21,8 @@ buildDunePackage {
 
   dontStrip = true;
 
+  buildInputs = lib.optional (lib.versionAtLeast eio.version "1.4") dune-configurator;
+
   propagatedBuildInputs = [
     eio_posix
   ]
diff --git a/pkgs/development/ocaml-modules/eio/posix.nix b/pkgs/development/ocaml-modules/eio/posix.nix
index 31ba1f8459c8..bbe6ac01b5df 100644
--- a/pkgs/development/ocaml-modules/eio/posix.nix
+++ b/pkgs/development/ocaml-modules/eio/posix.nix
@@ -20,8 +20,6 @@ buildDunePackage {
 
   minimalOCamlVersion = "5.0";
 
-  dontStrip = true;
-
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
   };
@@ -36,4 +34,6 @@ buildDunePackage {
     logs
     iomux
   ];
+
+  dontStrip = true;
 }
