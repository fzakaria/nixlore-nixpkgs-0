From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchcodec: 0.9.1 -> 0.10.0
Date: Mon, 09 Mar 2026 23:44:57 +0000
Message-ID: <498390.patch.92604f38a4ad@nixpkgs.nixlore.dev>
In-Reply-To: <498390@nixpkgs.nixlore.dev>
References: <498390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498390/commits/92604f38a4adee44866b179676832e61a30c0cc4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/torchcodec/compare/v0.9.1...v0.10.0

Changelog: https://github.com/meta-pytorch/torchcodec/releases/tag/v0.10.0
---
 .../python-modules/torchcodec/default.nix      | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index faa871520f9e..a72075cac0c0 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -24,16 +24,16 @@
   cudaSupport ? config.cudaSupport,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "torchcodec";
-  version = "0.9.1";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "torchcodec";
-    tag = "v${version}";
-    hash = "sha256-HyEv3WVCnFSl+hpF2Kj/5yb5zkvI3ToyD4/oSkD47LQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2uo2HtA5hh8s7F1Z8SS78bMwyOvw2H2j4p0Znan552I=";
   };
 
   postPatch = ''
@@ -48,6 +48,11 @@ buildPythonPackage rec {
       --replace-fail \
         '"ffmpeg"' \
         '"${lib.getExe ffmpeg}"'
+
+    substituteInPlace test/test_transform_ops.py \
+      --replace-fail \
+        'ffmpeg_cli = "ffmpeg"' \
+        'ffmpeg_cli = "${lib.getExe ffmpeg}"'
   '';
 
   nativeBuildInputs = [
@@ -146,6 +151,7 @@ buildPythonPackage rec {
       "test_contiguit"
       "test_crf_valid_value"
       "test_encode_to_tensor_long_outpu"
+      "test_num_channels"
       "test_round_trip"
       "test_video_encoder_against_ffmpeg_cli"
       "test_video_encoder_round_trip"
@@ -159,8 +165,8 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch media decoding and encoding";
     homepage = "https://github.com/meta-pytorch/torchcodec";
-    changelog = "https://github.com/meta-pytorch/torchcodec/releases/tag/${src.tag}";
+    changelog = "https://github.com/meta-pytorch/torchcodec/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
