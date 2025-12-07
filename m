From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchcodec: 0.8.1 -> 0.9.0
Date: Sun, 07 Dec 2025 20:59:16 +0000
Message-ID: <468785.patch.2c9b6175ce9e@nixpkgs.nixlore.dev>
In-Reply-To: <468785@nixpkgs.nixlore.dev>
References: <468785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468785/commits/2c9b6175ce9ea75f155dac7b160d628fef4bcc51
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/torchcodec/compare/v0.8.1...v0.9.0

Changelog: https://github.com/meta-pytorch/torchcodec/releases/tag/v0.9.0
---
 .../python-modules/torchcodec/default.nix       | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index fe26127cef26..06833d43c5c0 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "torchcodec";
-  version = "0.8.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "torchcodec";
     tag = "v${version}";
-    hash = "sha256-trYS4sRPSNmQLHZZS174zxbu74LT+39N23zOJdWwN6Q=";
+    hash = "sha256-QG7LX9G1HV2l75jsgsbM4ts6bg0wvsNhjml19b7yYEQ=";
   };
 
   postPatch = ''
@@ -44,17 +44,10 @@ buildPythonPackage rec {
         '"ffprobe"' \
         '"${lib.getExe' ffmpeg "ffprobe"}"'
 
-    substituteInPlace \
-      test/test_ops.py \
-      test/test_encoders.py \
+    substituteInPlace test/test_encoders.py \
       --replace-fail \
         '"ffmpeg"' \
         '"${lib.getExe ffmpeg}"'
-
-    substituteInPlace test/test_transform_ops.py \
-      --replace-fail \
-        'ffmpeg_cli = "ffmpeg"' \
-        'ffmpeg_cli = "${lib.getExe ffmpeg}"'
   '';
 
   nativeBuildInputs = [
@@ -92,7 +85,7 @@ buildPythonPackage rec {
 
   env = {
     # Upstream (Meta) is cautious with linking against GPL ffmpeg
-    # We explicitly want to link against our packages ffmpeg
+    # We explicitly want to link against our packaged ffmpeg
     I_CONFIRM_THIS_IS_NOT_A_LICENSE_VIOLATION = true;
 
     ENABLE_CUDA = cudaSupport;
@@ -151,8 +144,10 @@ buildPythonPackage rec {
       "test_against_to_file"
       "test_against_to_file"
       "test_contiguit"
+      "test_crf_valid_value"
       "test_encode_to_tensor_long_outpu"
       "test_round_trip"
+      "test_video_encoder_against_ffmpeg_cli"
       "test_video_encoder_round_trip"
 
       # RuntimeError: Requested next frame while there are no more frames left to decode
