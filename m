From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/50] python3Packages.torchaudio: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:45 +0000
Message-ID: <492257.patch.12d340b63468@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/12d340b634685101b94e9f185bdc3811f73426e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchaudio/default.nix     | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 581f288a5236..4f5e02968940 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -99,16 +99,19 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   env = {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
-  };
-
-  # https://github.com/pytorch/audio/blob/v2.1.0/docs/source/build.linux.rst#optional-build-torchaudio-with-a-custom-built-ffmpeg
-  FFMPEG_ROOT = symlinkJoin {
-    name = "ffmpeg";
-    paths = [
-      ffmpeg_6-full.bin
-      ffmpeg_6-full.dev
-      ffmpeg_6-full.lib
-    ];
+    # https://github.com/pytorch/audio/blob/v2.1.0/docs/source/build.linux.rst#optional-build-torchaudio-with-a-custom-built-ffmpeg
+    FFMPEG_ROOT = symlinkJoin {
+      name = "ffmpeg";
+      paths = [
+        ffmpeg_6-full.bin
+        ffmpeg_6-full.dev
+        ffmpeg_6-full.lib
+      ];
+    };
+    BUILD_SOX = 0;
+    BUILD_KALDI = 0;
+    BUILD_RNNT = 0;
+    BUILD_CTC_DECODER = 0;
   };
 
   nativeBuildInputs = [
@@ -136,11 +139,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   dependencies = [ torch ];
 
-  BUILD_SOX = 0;
-  BUILD_KALDI = 0;
-  BUILD_RNNT = 0;
-  BUILD_CTC_DECODER = 0;
-
   preConfigure = lib.optionalString rocmSupport ''
     export ROCM_PATH=${rocmtoolkit_joined}
     export PYTORCH_ROCM_ARCH="${gpuTargetString}"
