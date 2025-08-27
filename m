From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:10:33 +0000
Message-ID: <437567.patch.ad1e76f3ab36@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567/commits/ad1e76f3ab36d58cddcf8729b10c75d46b576333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the number of rebuilds for pandoc / haskell-updates by
about 700 linux packages.
---
 .../development/libraries/nuspell/default.nix | 22 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
index cf5f2e2177fd..7bb53011c947 100644
--- a/pkgs/development/libraries/nuspell/default.nix
+++ b/pkgs/development/libraries/nuspell/default.nix
@@ -7,7 +7,6 @@
   pkg-config,
   icu,
   catch2_3,
-  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,9 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-  ]
-  ++ lib.optionals enableManpages [
-    buildPackages.pandoc
   ];
 
   buildInputs = [ catch2_3 ];
@@ -35,8 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DBUILD_TESTING=YES"
-  ]
-  ++ lib.optionals (!enableManpages) [
     "-DBUILD_DOCS=OFF"
   ];
 
@@ -48,6 +42,22 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  passthru = lib.optionalAttrs buildPackages.pandoc.compiler.bootstrapAvailable {
+    man = stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-man";
+      inherit (finalAttrs) version src meta;
+      sourceRoot = "${finalAttrs.src.name}/docs";
+      nativeBuildInputs = [
+        cmake
+        buildPackages.pandoc
+      ];
+      cmakeFlags = [
+        "-DBUILD_MAN=YES"
+        "-DBUILD_TOOLS=YES"
+      ];
+    };
+  };
+
   meta = {
     description = "Free and open source C++ spell checking library";
     mainProgram = "nuspell";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd93bce55693..31e8d9a6cbda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8623,6 +8623,7 @@ with pkgs;
   nssTools = nss.tools;
 
   nuspell = callPackage ../development/libraries/nuspell { };
+  nuspell-man = nuspell.man;
   nuspellWithDicts =
     dicts: callPackage ../development/libraries/nuspell/wrapper.nix { inherit dicts; };
 
