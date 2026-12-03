From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.pyezvizapi: 1.0.5.0 -> 2.8.0
Date: Thu, 03 Dec 2026 01:25:24 +0000
Message-ID: <596878.patch.7db719001445@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/7db719001445ca64ffb12abe53a43c88ab70e825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RenierM26/pyEzvizApi/compare/v1.0.5.0...v2.8.0

Changelog: https://github.com/RenierM26/pyEzvizApi/blob/v2.8.0/CHANGELOG.md
---
 .../python-modules/pyezvizapi/default.nix     | 54 +++++++++++++++----
 1 file changed, 44 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index e45d19712b6f..d8d80deb281e 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -1,48 +1,82 @@
 {
   lib,
+  av,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
+  ffmpeg,
   paho-mqtt,
-  pandas,
+  pillow,
   pycryptodome,
+  pytestCheckHook,
+  python,
   requests,
   setuptools,
+  tzdata,
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyezvizapi";
-  version = "1.0.5.0";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RenierM26";
     repo = "pyEzvizApi";
-    tag = "v${version}";
-    hash = "sha256-m3rj8ELu8/X/3TPtC1wfN8VOs7eHKb4DNvb7JAoKXfE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PKJvAnFVlkF8mosTYNmB9uekWPp59bYJaivaaWs8HCw=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/cli/test_cli.py tests/streaming/local/test_local_stream_{media,idmx}.py \
+      --replace-fail '#!/usr/bin/env python3' '#!${python.interpreter}'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
+    cryptography
     paho-mqtt
-    pandas
     pycryptodome
     requests
+    tzdata
     xmltodict
   ];
 
+  optional-dependencies = {
+    images = [ pillow ];
+    streaming = [ av ];
+  };
+
   pythonImportsCheck = [ "pyezvizapi" ];
 
-  # test_cam_rtsp.py is not actually a unit test
-  doCheck = false;
+  nativeCheckInputs = [
+    ffmpeg
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  disabledTests = [
+    "test_close_releases_backpressure_from_a_full_child_pipe"
+    # runs sys.executable
+    "test_complete_export_surface_and_cli_parser_load_without_optional_runtimes"
+    "test_reap_kills_surviving_output_descendants_even_when_leader_exits"
+    # rewrites sys.path
+    "test_implementation_can_be_imported_first_in_a_fresh_interpreter"
+    # ffmpeg fails
+    "test_native_timing_remux_preserves_variable_video_and_missing_aac"
+    # OSError: [Errno 95] Operation not supported
+    "test_shared_replacement_preserves_xattrs_or_leaves_original"
+    "test_shared_replacement_restores_posix_acl_after_mode"
+  ];
 
   meta = {
     description = "Python interface for Ezviz cameras";
     homepage = "https://github.com/RenierM26/pyEzvizApi";
-    changelog = "https://github.com/RenierM26/pyEzvizApi/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/RenierM26/pyEzvizApi/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "pyezviz";
   };
-}
+})
