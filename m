From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.orbax-checkpoint: 0.12.7 -> 0.12.8
Date: Thu, 22 Oct 2026 11:21:02 +0000
Message-ID: <577289.patch.8aa3deb22835@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/8aa3deb22835f4d98e7da5059623cbadf5cdf990
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.12.7...v0.12.8

Changelog: https://github.com/google/orbax/blob/v0.12.8/checkpoint/CHANGELOG.md
---
 .../python-modules/orbax-checkpoint/default.nix       | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 53d57b2bb639..910127a344c6 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.7";
+  version = "0.12.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-19JYJikTaQ/UKEB7IAkFam2/zsgfgV5H9SU6A0ysqsQ=";
+    hash = "sha256-+jE6piKv1Q/e/nVwnJeufrMfzVv/LEZh7c+/UMDobGM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
@@ -184,6 +184,13 @@ buildPythonPackage (finalAttrs: {
     #   /build/source/checkpoint/orbax/checkpoint/experimental/v1/_src/metadata/serialization_test.py
     "orbax/checkpoint/experimental/v1/_src/metadata/serialization_test.py"
 
+    # import file mismatch:
+    # imported module 'deletion_test' has this __file__ attribute:
+    #   /build/source/checkpoint/orbax/checkpoint/experimental/v1/_src/deletion/deletion_test.py
+    # which is not the same as the test file we want to collect:
+    #   /build/source/checkpoint/orbax/checkpoint/experimental/v1/_src/training/deletion_test.py
+    "orbax/checkpoint/experimental/v1/_src/training/deletion_test.py"
+
     # E   FileNotFoundError: [Errno 2] No such file or directory:
     # '/build/absl_testing/DefaultSnapshotTest/runTest/root/path/to/source/data.txt'
     "orbax/checkpoint/_src/path/snapshot/snapshot_test.py"
