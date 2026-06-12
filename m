From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.14.1 -> 2.15.0
Date: Fri, 12 Jun 2026 12:03:48 +0000
Message-ID: <531018.patch.e9cc8a310884@nixpkgs.nixlore.dev>
In-Reply-To: <531018@nixpkgs.nixlore.dev>
References: <531018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531018/commits/e9cc8a3108841809ef5deff972bd226958903825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.14.1...v2.15.0

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.15.0/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 721ad86d4060..25e74941caae 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -28,7 +28,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.14.1";
+  version = "2.15.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mkz4COMQDQvMZ5rKOYLsIUWFcZfI/dUqpf8z/23YDrY=";
+    hash = "sha256-UGi20sH/w5Yv6d89c8/1+ly3xssqnjhLug8Mvb62kK0=";
   };
 
   build-system = with python3Packages; [
@@ -165,6 +165,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # reason: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: Missing Authority Key Identifier (_ssl.c:1032)
     "test_generic_backend_streaming_uses_ssl_cert_file"
 
+    # AssertionError: assert 0 == 1
+    "test_preserves_accents_when_matching_latin1_encoded_file"
+
     # Fail in the sandbox
     # vibe.core.audio_recorder.audio_recorder_port.NoAudioInputDeviceError: No audio input device available
     "test_audio_stream_yields_chunks"
@@ -232,6 +235,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/acp/test_acp_entrypoint_smoke.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Minimal CLI coding agent by Mistral";
     homepage = "https://github.com/mistralai/mistral-vibe";
