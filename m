From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aws-lc-fips: enable strictDeps and __structuredAttrs, format
Date: Tue, 28 Apr 2026 15:40:54 +0000
Message-ID: <514445.patch.cdf7fd95b697@nixpkgs.nixlore.dev>
In-Reply-To: <514445@nixpkgs.nixlore.dev>
References: <514445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514445/commits/cdf7fd95b697e114e2fc221f65a6dc81125444a7
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses nixpkgs-vet findings on the init PR (NPV-164, NPV-166):
new packages must opt into strictDeps and __structuredAttrs.

Both verified to still build cleanly with the changes (validated 2.0.0
and recommended 3.3.0 on x86_64-linux).

Reformatted to nixfmt-rfc-style.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../aw/aws-lc-fips-recommended/package.nix    | 46 +++++++++++-----
 .../aw/aws-lc-fips-validated/package.nix      | 52 +++++++++++++------
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix b/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
index 6563fcec5593..2b456db12bd8 100644
--- a/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
+++ b/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
@@ -9,16 +9,17 @@
 #
 # The build instruction from security policy documents are followed as closely as is practical.
 #
-{ lib
-, clangStdenv  # FIPS delocator tool expects clang
-, cmakeMinimal
-, fetchurl
-, unzip
-, gnumake
-, go
-, perl
-, nix-update-script
-, useSharedLibraries ? !clangStdenv.hostPlatform.isStatic
+{
+  lib,
+  clangStdenv, # FIPS delocator tool expects clang
+  cmakeMinimal,
+  fetchurl,
+  unzip,
+  gnumake,
+  go,
+  perl,
+  nix-update-script,
+  useSharedLibraries ? !clangStdenv.hostPlatform.isStatic,
 }:
 
 let
@@ -29,6 +30,9 @@ clangStdenv.mkDerivation {
   pname = "aws-lc-fips";
   inherit version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Use fetchurl with zip so that hash correlates to hash from security policy documents.
   src = fetchurl {
     url = "https://github.com/aws/aws-lc/archive/refs/tags/${tag}.zip";
@@ -43,16 +47,27 @@ clangStdenv.mkDerivation {
     runHook postUnpack
   '';
 
-  outputs = [ "out" "bin" "dev" ];
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
 
-  nativeBuildInputs = [ cmakeMinimal gnumake go perl unzip ];
+  nativeBuildInputs = [
+    cmakeMinimal
+    gnumake
+    go
+    perl
+    unzip
+  ];
 
   # Per NIST security policy:
   # Dynamic: cmake -DFIPS=1 -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=1 ..
   # Static:  cmake -DFIPS=1 ..
   cmakeFlags = [
     "-DFIPS=1"
-  ] ++ lib.optionals useSharedLibraries [
+  ]
+  ++ lib.optionals useSharedLibraries [
     "-DCMAKE_BUILD_TYPE=Release"
     "-DBUILD_SHARED_LIBS=1"
   ];
@@ -92,7 +107,10 @@ clangStdenv.mkDerivation {
   meta = {
     description = "AWS-LC cryptographic library (FIPS recommended)";
     homepage = "https://github.com/aws/aws-lc";
-    license = [ lib.licenses.asl20 lib.licenses.isc ];
+    license = [
+      lib.licenses.asl20
+      lib.licenses.isc
+    ];
     maintainers = [ lib.maintainers.goertzenator ];
     platforms = lib.platforms.unix;
     mainProgram = "bssl";
diff --git a/pkgs/by-name/aw/aws-lc-fips-validated/package.nix b/pkgs/by-name/aw/aws-lc-fips-validated/package.nix
index 479dd5538255..19d134eeecdf 100644
--- a/pkgs/by-name/aw/aws-lc-fips-validated/package.nix
+++ b/pkgs/by-name/aw/aws-lc-fips-validated/package.nix
@@ -9,19 +9,20 @@
 #
 # The build instruction from security policy documents are followed as closely as is practical.
 #
-{ lib
-, clangStdenv  # FIPS delocator tool expects clang
-, cmakeMinimal
-, fetchurl
-, unzip
-, gnumake
-, go
-, perl
-, writeShellScript
-, curl
-, jq
-, common-updater-scripts
-, useSharedLibraries ? !clangStdenv.hostPlatform.isStatic
+{
+  lib,
+  clangStdenv, # FIPS delocator tool expects clang
+  cmakeMinimal,
+  fetchurl,
+  unzip,
+  gnumake,
+  go,
+  perl,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+  useSharedLibraries ? !clangStdenv.hostPlatform.isStatic,
 }:
 
 let
@@ -32,6 +33,9 @@ clangStdenv.mkDerivation {
   pname = "aws-lc-fips";
   inherit version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Use fetchurl with zip so that hash correlates to hash from security policy documents.
   src = fetchurl {
     url = "https://github.com/aws/aws-lc/archive/refs/tags/${tag}.zip";
@@ -46,9 +50,19 @@ clangStdenv.mkDerivation {
     runHook postUnpack
   '';
 
-  outputs = [ "out" "bin" "dev" ];
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
 
-  nativeBuildInputs = [ cmakeMinimal gnumake go perl unzip ];
+  nativeBuildInputs = [
+    cmakeMinimal
+    gnumake
+    go
+    perl
+    unzip
+  ];
 
   # Per NIST security policy:
   # Dynamic: cmake -DFIPS=1 -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=1 ..
@@ -60,7 +74,8 @@ clangStdenv.mkDerivation {
   cmakeFlags = [
     "-DFIPS=1"
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ] ++ lib.optionals useSharedLibraries [
+  ]
+  ++ lib.optionals useSharedLibraries [
     "-DCMAKE_BUILD_TYPE=Release"
     "-DBUILD_SHARED_LIBS=1"
   ];
@@ -117,7 +132,10 @@ clangStdenv.mkDerivation {
   meta = {
     description = "AWS-LC cryptographic library (FIPS validated)";
     homepage = "https://github.com/aws/aws-lc";
-    license = [ lib.licenses.asl20 lib.licenses.isc ];
+    license = [
+      lib.licenses.asl20
+      lib.licenses.isc
+    ];
     maintainers = [ lib.maintainers.goertzenator ];
     platforms = lib.platforms.unix;
     mainProgram = "bssl";
