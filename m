From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.28.0 -> 1.29.0
Date: Mon, 14 Sep 2026 09:50:29 +0000
Message-ID: <563152.patch.18797baa3e07@nixpkgs.nixlore.dev>
In-Reply-To: <563152@nixpkgs.nixlore.dev>
References: <563152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563152/commits/18797baa3e0791678f060cbcaed476a719d3c31f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.28.0...v1.29.0

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.29.0
---
 .../cuda-modules/packages/cudnn-frontend/package.nix     | 4 ++--
 .../python-modules/nvidia-cudnn-frontend/default.nix     | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index bcdc2aa71492..9637762912e2 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oMsXgbLHhCnU+Q7bItzAPAN0U8LL4ZZCuXJwFKbJpEg=";
+    hash = "sha256-fCmsjglU4rSreN4249ZL/Y0dY0v8se1Jbani2UZT36g=";
   };
 
   # nlohmann_json should be the only vendored dependency.
diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
index 4fe7bf603996..2ac8e4993d84 100644
--- a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
+++ b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
@@ -18,6 +18,10 @@
   # propagatedBuildInputs
   nlohmann_json,
 
+  # dependencies
+  apache-tvm-ffi,
+  nvidia-cutlass-dsl,
+
   # tests
   looseversion,
   pytestCheckHook,
@@ -74,6 +78,11 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     nlohmann_json
   ];
 
+  dependencies = [
+    apache-tvm-ffi
+    nvidia-cutlass-dsl
+  ];
+
   pythonImportsCheck = [ "cudnn" ];
 
   # requires GPU
