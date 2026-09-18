From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] treewide: disable python bulk updater for monorepo NVIDIA/cuda-python
Date: Fri, 18 Sep 2026 19:11:54 +0000
Message-ID: <564691.patch.526eacb46632@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/526eacb46632da9ff040ede74418de9ae0c174bc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-bindings/default.nix           | 10 +++++++---
 pkgs/development/python-modules/cuda-core/default.nix  |  2 ++
 .../python-modules/cuda-pathfinder/default.nix         |  5 +++++
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 24eafaad0a28..e6f59989dbbf 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -222,9 +222,13 @@ buildPythonPackage (finalAttrs: {
 
   # Tests need access to a GPU
   doCheck = false;
-  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
-    requiredSystemFeatures = [ "cuda" ];
-    doInstallCheck = true;
+  passthru = {
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+      doInstallCheck = true;
+    };
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index 4db759088e95..563d84c3bfaf 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -180,6 +180,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   doCheck = false;
 
   passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
     tests = {
       import-clean-env =
         runCommand "import-clean-env-cuda-core"
diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index e0ca2f6f0d78..e958174230a8 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -49,6 +49,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "one-stop solution for locating CUDA components";
     homepage = "https://github.com/NVIDIA/cuda-python/tree/main/cuda_pathfinder";
