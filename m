From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cudaPackages.tensorrt-samples: Support TensorRT 11.0.0
Date: Tue, 09 Jun 2026 15:16:43 +0000
Message-ID: <529978.patch.4e72179a5a86@nixpkgs.nixlore.dev>
In-Reply-To: <529978@nixpkgs.nixlore.dev>
References: <529978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529978/commits/4e72179a5a86c35f9052c30a2d109660dd6102af
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/tensorrt-samples/package.nix     | 7 ++++++-
 .../cuda-modules/packages/tensorrt-samples/passthru.nix    | 7 +++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index f292e0ffc3de..648f72490ea2 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -121,6 +121,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v10.16";
         hash = "sha256-Wm5oOXxAIpIlwiJKhH0WjgUAuTB9H2xFEVpM/sO36qk=";
       };
+      "11.0.0" = {
+        tag = "v11.0";
+        hash = "sha256-xbGMxCSDTixR0fOoOABWyEVE4S9x031L3i5KQwPu24Y=";
+      };
     }
   );
 
@@ -135,7 +139,8 @@ backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)' \
         '# find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)'
-
+  ''
+  + optionalString (lib.versionOlder finalAttrs.version "11.0") ''
     nixLog "patching $PWD/CMakeLists.txt to use find_package(CUDAToolkit) instead of find_package(CUDA)"
     substituteInPlace "$PWD"/CMakeLists.txt \
       --replace-fail \
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 8b2eea89ebd1..246bd8baa41f 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -20,6 +20,12 @@ in
         url = "https://github.com/NVIDIA/TensorRT/releases/download/v10.14/tensorrt_sample_data_20251106.zip";
         hash = "sha256-IA1pH8idtk/7FD1Tf0hKtyP7A5SW/2ugezyBRluG8yk=";
       };
+
+      sample-data_11_0_0 = {
+        url = "https://github.com/NVIDIA/TensorRT/releases/download/v11.0/tensorrt_sample_data_20260602.zip";
+        hash = "sha256-4SFzdg1fQS/ot1AtF5VsECjgxCGrV9E62S1B7/1g5c4=";
+        stripRoot = false;
+      };
     in
     fetchzip (
       if older "10.14.1" then
@@ -28,6 +34,7 @@ in
         lib.getAttr finalAttrs.version {
           "10.14.1" = sample-data_10_14_1;
           "10.16.1" = sample-data_10_14_1; # Release 10.16 is missing sample data
+          "11.0.0" = sample-data_11_0_0;
         }
     );
 
