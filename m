From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invoiceplane: fix build
Date: Wed, 27 Aug 2025 13:08:33 +0000
Message-ID: <437512.patch.441241887fb0@nixpkgs.nixlore.dev>
In-Reply-To: <437512@nixpkgs.nixlore.dev>
References: <437512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437512/commits/441241887fb0700d9e8216738cce7b43e2f2888a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applyPatches needs to be used to patch the src for vendorHash to pick up
the changes to composer.json and composer.lock

(cherry picked from commit 8ff9f7c80efffa17d18bc6853eb77ca4bfb4e494)
---
 pkgs/by-name/in/invoiceplane/package.nix | 25 +++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index 4fa9b79c69d2..35f54a6775bb 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   nixosTests,
   fetchYarnDeps,
-  nodejs,
+  applyPatches,
   php,
   yarnConfigHook,
   yarnBuildHook,
@@ -24,23 +24,26 @@ php.buildComposerProject2 (finalAttrs: {
   pname = "invoiceplane";
   inherit version;
 
-  src = fetchFromGitHub {
-    owner = "InvoicePlane";
-    repo = "InvoicePlane";
-    tag = "v${version}";
-    hash = "sha256-XNjdFWP5AEulbPZcMDXYSdDhaLWlgu3nnCSFnjUjGpk=";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "InvoicePlane";
+      repo = "InvoicePlane";
+      tag = "v${version}";
+      hash = "sha256-XNjdFWP5AEulbPZcMDXYSdDhaLWlgu3nnCSFnjUjGpk=";
+    };
+    patches = [
+      # Fix composer.json validation
+      # See https://github.com/InvoicePlane/InvoicePlane/pull/1306
+      ./fix_composer_validation.patch
+    ];
   };
 
   patches = [
     # yarn.lock missing some resolved attributes and fails
     ./fix-yarn-lock.patch
-
-    # Fix composer.json validation
-    # See https://github.com/InvoicePlane/InvoicePlane/pull/1306
-    ./fix_composer_validation.patch
   ];
 
-  vendorHash = "sha256-qnWLcEabQpu0Yp4Q2NWQm4XFV4YW679cvXo6p/dDECI=";
+  vendorHash = "sha256-UCYAnECuIbIYg1T4I8I9maXVKXJc1zkyauBuIy5frTY=";
 
   nativeBuildInputs = [
     yarnConfigHook
