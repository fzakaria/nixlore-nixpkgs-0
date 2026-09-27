From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_nixtamal:_2.0.0_=E2=86=92_2.0.1?=
Date: Sun, 27 Sep 2026 11:25:30 +0000
Message-ID: <567439.patch.2ec276c07ae0@nixpkgs.nixlore.dev>
In-Reply-To: <567439@nixpkgs.nixlore.dev>
References: <567439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567439/commits/2ec276c07ae08e0418adb057c752c7398af6f459
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index bb39527b413c..cfd96f7d6c12 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -11,6 +11,7 @@
   coreutils,
   curl,
   gawk,
+  nix,
   nix-prefetch-darcs,
   nix-prefetch-fossil,
   nix-prefetch-git,
@@ -21,7 +22,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "2.0.0";
+  version = "2.0.1";
   release_year = 2026;
 
   minimalOCamlVersion = "5.3";
@@ -30,9 +31,18 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-7DW0M1rjEMf6hk9niMf9LShD5+xsY2MA4Lf8DElfx3g=";
+    hash = "sha256-KECJUCvlQz6YpDpktlmLSMiBZPn4qZkA0Ye3aaHHi0Q=";
   };
 
+  outputs = [
+    "bin"
+    "data"
+    "doc"
+    "lib"
+    "man"
+    "out"
+  ];
+
   nativeBuildInputs = [
     makeBinaryWrapper
     removeReferencesTo
@@ -71,6 +81,10 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     xdg
   ];
 
+  nativeCheckInputs = [
+    nix
+  ];
+
   checkInputs = with ocamlPackages; [
     alcotest
     ppx_deriving_qcheck
@@ -86,15 +100,6 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
   doCheck = true;
 
-  outputs = [
-    "bin"
-    "data"
-    "doc"
-    "lib"
-    "man"
-    "out"
-  ];
-
   installPhase = ''
     runHook preInstall
 
