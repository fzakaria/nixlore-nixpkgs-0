From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchcodec: init at 0.8.1
Date: Wed, 29 Oct 2025 22:53:28 +0000
Message-ID: <456843.patch.40856f9ca868@nixpkgs.nixlore.dev>
In-Reply-To: <456843@nixpkgs.nixlore.dev>
References: <456843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456843/commits/40856f9ca8682d20508c382d8e948aad557747da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchcodec/default.nix     | 171 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 173 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchcodec/default.nix

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
new file mode 100644
index 000000000000..fe26127cef26
--- /dev/null
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -0,0 +1,171 @@
+{
+  lib,
+  stdenv,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  ffmpeg,
+  cudaPackages,
+
+  # build-system
+  cmake,
+  setuptools,
+  torch,
+
+  # tests
+  pytestCheckHook,
+  torchvision,
+
+  cudaSupport ? config.cudaSupport,
+}:
+
+buildPythonPackage rec {
+  pname = "torchcodec";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "torchcodec";
+    tag = "v${version}";
+    hash = "sha256-trYS4sRPSNmQLHZZS174zxbu74LT+39N23zOJdWwN6Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      test/utils.py \
+      test/test_encoders.py \
+      --replace-fail \
+        '"ffprobe"' \
+        '"${lib.getExe' ffmpeg "ffprobe"}"'
+
+    substituteInPlace \
+      test/test_ops.py \
+      test/test_encoders.py \
+      --replace-fail \
+        '"ffmpeg"' \
+        '"${lib.getExe ffmpeg}"'
+
+    substituteInPlace test/test_transform_ops.py \
+      --replace-fail \
+        'ffmpeg_cli = "ffmpeg"' \
+        'ffmpeg_cli = "${lib.getExe ffmpeg}"'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    ffmpeg
+  ]
+  ++ lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cuda_cudart
+      cuda_nvrtc
+      libcublas # cublas_v2.h
+      libcusolver # cusolverDn.h
+      libcusparse # cusparse.h
+      libnpp # nppicc
+    ]
+  );
+
+  build-system = [
+    cmake
+    setuptools
+    torch
+  ];
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    torch
+  ];
+
+  env = {
+    # Upstream (Meta) is cautious with linking against GPL ffmpeg
+    # We explicitly want to link against our packages ffmpeg
+    I_CONFIRM_THIS_IS_NOT_A_LICENSE_VIOLATION = true;
+
+    ENABLE_CUDA = cudaSupport;
+  };
+
+  pythonImportsCheck = [ "torchcodec" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torchvision
+  ];
+
+  disabledTests =
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # AssertionError: index 0
+      "test_get_frames_played_at"
+
+      # AssertionError: Tensor-likes are not equal!
+      "test_against_cli"
+      "test_against_ref"
+      "test_color_conversion_library"
+      "test_color_conversion_library_with_dimension_order"
+      "test_compile"
+      "test_compile_seek_and_next"
+      "test_create_decoder"
+      "test_crop_transform"
+      "test_custom_frame_mappings_json_and_bytes"
+      "test_file_like_decoding"
+      "test_get_frame_at"
+      "test_get_frame_at_av1"
+      "test_get_frame_at_index"
+      "test_get_frame_at_pts"
+      "test_get_frame_played_at"
+      "test_get_frame_played_at_h265"
+      "test_get_frame_with_info_at_index"
+      "test_get_frames_at"
+      "test_get_frames_at_indices"
+      "test_get_frames_at_indices_negative_indices"
+      "test_get_frames_by_pts_in_range"
+      "test_get_frames_in_range"
+      "test_get_frames_in_range_slice_indices_syntax"
+      "test_get_frames_with_missing_num_frames_metadata"
+      "test_getitem_int"
+      "test_getitem_numpy_int"
+      "test_getitem_slice"
+      "test_iteration"
+      "test_seek_and_next"
+      "test_seek_mode_custom_frame_mappings"
+      "test_seek_to_negative_pts"
+      "test_throws_exception_at_eof"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      # RuntimeError: Invalid AVIO context holder
+      "test_1d_samples"
+      "test_against_cli"
+      "test_against_to_file"
+      "test_against_to_file"
+      "test_contiguit"
+      "test_encode_to_tensor_long_outpu"
+      "test_round_trip"
+      "test_video_encoder_round_trip"
+
+      # RuntimeError: Requested next frame while there are no more frames left to decode
+      "test_next"
+      "test_throws_exception_at_eof"
+      "test_throws_exception_if_seek_too_far"
+    ];
+
+  meta = {
+    description = "PyTorch media decoding and encoding";
+    homepage = "https://github.com/meta-pytorch/torchcodec";
+    changelog = "https://github.com/meta-pytorch/torchcodec/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 579114e4f01b..e4334ca2a112 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18685,6 +18685,8 @@ self: super: with self; {
 
   torchbench = callPackage ../development/python-modules/torchbench { };
 
+  torchcodec = callPackage ../development/python-modules/torchcodec { };
+
   torchcrepe = callPackage ../development/python-modules/torchcrepe { };
 
   torchdiffeq = callPackage ../development/python-modules/torchdiffeq { };
