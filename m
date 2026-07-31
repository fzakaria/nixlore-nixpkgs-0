From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] photoprism: define update scripts
Date: Fri, 31 Jul 2026 00:33:07 +0000
Message-ID: <547600.patch.428915ba38fd@nixpkgs.nixlore.dev>
In-Reply-To: <547600@nixpkgs.nixlore.dev>
References: <547600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547600/commits/428915ba38fd177e7f994d6c54d8b80de805fd38
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix  |  3 +++
 pkgs/by-name/ph/photoprism/frontend.nix |  3 +++
 pkgs/by-name/ph/photoprism/package.nix  | 22 +++++++++++++++++++---
 3 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 7f07b690a879..a37c0170b68a 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -8,6 +8,7 @@
   pkg-config,
   vips,
   symlinkJoin,
+  nix-update-script,
 }:
 
 let
@@ -57,6 +58,8 @@ buildGoModule {
 
   CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://photoprism.app";
     description = "Photoprism's backend";
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index 3d81ca8f7c5c..bbbeafb93063 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   src,
   version,
+  nix-update-script,
 }:
 
 buildNpmPackage {
@@ -22,6 +23,8 @@ buildNpmPackage {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://photoprism.app";
     description = "Photoprism's frontend";
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 84a91d43237a..d218c04d695c 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -14,6 +14,7 @@
   callPackage,
   nixosTests,
   librsvg,
+  nix-update-script,
 }:
 
 let
@@ -56,7 +57,7 @@ let
   assets_path = "$out/share/photoprism";
 in
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
+  inherit pname version src;
 
   nativeBuildInputs = [
     makeWrapper
@@ -96,8 +97,23 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-  passthru.tests.photoprism = nixosTests.photoprism;
+  passthru = {
+    inherit backend frontend;
+
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+      photoprism = nixosTests.photoprism;
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "backend"
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
 
   meta = {
     homepage = "https://photoprism.app";
