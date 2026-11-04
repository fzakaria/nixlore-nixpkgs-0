From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.orbax-checkpoint: 0.12.8 -> 0.12.9
Date: Wed, 04 Nov 2026 21:57:24 +0000
Message-ID: <583338.patch.1001363942e0@nixpkgs.nixlore.dev>
In-Reply-To: <583338@nixpkgs.nixlore.dev>
References: <583338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583338/commits/1001363942e066cb6981dd55b1340e09e66acbe2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.12.8...v0.12.9

Changelog: https://github.com/google/orbax/blob/v0.12.9/checkpoint/CHANGELOG.md
---
 .../python-modules/orbax-checkpoint/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 910127a344c6..baa2fdaa6ad2 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.8";
+  version = "0.12.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+jE6piKv1Q/e/nVwnJeufrMfzVv/LEZh7c+/UMDobGM=";
+    hash = "sha256-V5rW980JMi8A3OMJdl82smKKB+4Ld5h15ICToRVU8GA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
@@ -76,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     uvloop
   ]
   ++ etils.optional-dependencies.epath
+  ++ etils.optional-dependencies.epath-gcs
   ++ etils.optional-dependencies.epy;
 
   nativeCheckInputs = [
@@ -128,6 +129,9 @@ buildPythonPackage (finalAttrs: {
     "test_memory_size"
     "test_number_of_broadcasts"
     "test_tree_memory_per_device"
+
+    # ValueError: cannot reshape array of size 1 into shape (2,0)
+    "CopyDeviceArraysForAsyncTransferTest"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Probably failing because of a filesystem impurity
