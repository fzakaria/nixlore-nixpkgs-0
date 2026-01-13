From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocaml: Enable tests for the ocaml compilers
Date: Tue, 13 Jan 2026 19:46:42 +0000
Message-ID: <479795.patch.b6368258c3a2@nixpkgs.nixlore.dev>
In-Reply-To: <479795@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795/commits/b6368258c3a27ae1b4fd940cec4cc9b843411805
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.09.nix    | 3 +++
 pkgs/development/compilers/ocaml/4.10.nix    | 4 ++++
 pkgs/development/compilers/ocaml/generic.nix | 9 ++++++++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/4.09.nix b/pkgs/development/compilers/ocaml/4.09.nix
index d67a43273bc0..7e3685d8d365 100644
--- a/pkgs/development/compilers/ocaml/4.09.nix
+++ b/pkgs/development/compilers/ocaml/4.09.nix
@@ -7,6 +7,9 @@ import ./generic.nix {
   # Breaks build with Clang
   hardeningDisable = [ "strictoverflow" ];
 
+  # Tests do not seem to run on this old version
+  doCheck = false;
+
   patches = [
     ./4.09.1-Werror.patch
     # Compatibility with Glibc 2.34
diff --git a/pkgs/development/compilers/ocaml/4.10.nix b/pkgs/development/compilers/ocaml/4.10.nix
index 48d01a5a8c8d..b5eb694e84c0 100644
--- a/pkgs/development/compilers/ocaml/4.10.nix
+++ b/pkgs/development/compilers/ocaml/4.10.nix
@@ -3,6 +3,10 @@ import ./generic.nix {
   minor_version = "10";
   patch_version = "2";
   sha256 = "sha256-locUYQeCgtXbAiB32JveJchfteN2YStE+MN9ToTwAOM=";
+
+  # Tests do not seem to run on this old version
+  doCheck = false;
+
   patches = [
     ./glibc-2.34-for-ocaml-4.10-and-11.patch
   ];
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index a9fc24a997dc..1dd7b974f181 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -3,6 +3,7 @@
   major_version,
   patch_version,
   patches ? [ ],
+  doCheck ? true,
   ...
 }@args:
 let
@@ -83,6 +84,7 @@ let
 in
 
 stdenv.mkDerivation (
+  finalArgs:
   args
   // {
 
@@ -115,7 +117,9 @@ stdenv.mkDerivation (
         "-host ${stdenv.hostPlatform.config}"
         "-target ${stdenv.targetPlatform.config}"
       ]
-      ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers");
+      ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers")
+      ++ optional finalArgs.doCheck "--enable-ocamltest";
+
     dontAddStaticConfigureFlags = lib.versionOlder version "4.08";
 
     env =
@@ -195,6 +199,9 @@ stdenv.mkDerivation (
       nativeCompilers = useNativeCompilers;
     };
 
+    checkTarget = "tests";
+    inherit doCheck;
+
     meta = {
       homepage = "https://ocaml.org/";
       branch = versionNoPatch;
