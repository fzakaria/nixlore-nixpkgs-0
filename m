From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe: 3.1.5 -> 3.2.2
Date: Wed, 09 Dec 2026 21:00:54 +0000
Message-ID: <600018.patch.5b5ed1e934e1@nixpkgs.nixlore.dev>
In-Reply-To: <600018@nixpkgs.nixlore.dev>
References: <600018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600018/commits/5b5ed1e934e15c868b67fbcb9c5b41c6c54b6cfe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209210054.d28P_to-87xmHilY9YGTnoVNUw2xbdliJFolcH5APV4@z>

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.1.5...v3.2.2

Changelog: https://github.com/mistralai/mistral-vibe/releases/tag/v3.2.2
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 33 ++++++++++++++++++++----
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix | 28 ++++++++++++++------
 2 files changed, 48 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 025a1dae877e..05231edf9fc5 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.1.5";
+  version = "3.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yGJHCg4R9zOiY+tfxyOSCUOtqr7dBna59zcGSwp0WkI=";
+    hash = "sha256-GQWnuzgEtdEdzGSpnZteVR+63TtqzeEYU5dBrKxcFqg=";
   };
 
   patches = [
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
-    hash = "sha256-HGYTsDY9XOprkaJfPM7ECzyeugBGiGCwyYXr1UFvVxc=";
+    hash = "sha256-pE6+SVwQRCcanW3gmPYaHtx/CVXggglNuAIE+ZlPTwc=";
   };
 
   nativeBuildInputs = [
@@ -74,6 +74,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRemoveDeps = [
     # Not packaged in nixpkgs, and not imported by vibe
     "opentelemetry-exporter-otlp-common"
+    # Not packaged in nixpkgs, and not imported by vibe
+    "mistralai-otel-observability"
     # Not packaged in nixpkgs. Provides the `mistralai.vibe.harness` target runtime,
     # which vibe itself does not import (only tests/app_server/test_session_api_rename.py)
     "mistralai-vibe-harness"
@@ -96,6 +98,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       croniter
       cryptography
       eval-type-backport
+      filelock
       gitdb
       gitpython
       giturlparse
@@ -160,7 +163,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       starlette
       structlog
       tenacity
-      tomli-w
+      tomlkit
       tree-sitter
       tree-sitter-bash
       truststore
@@ -188,7 +191,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.pytestCheckHook
     python3Packages.respx
     python3Packages.rich
-    python3Packages.tomlkit
+    python3Packages.tomli-w
     uv
     versionCheckHook
     writableTmpDirAsHomeHook
@@ -198,6 +201,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Make sure that the installed runtime, which ships the native extension, is imported
   preCheck = ''
     rm -rf mistralai_vibe_local_harness
+  ''
+  # Vibe logs an extra "Loaded custom SSL certificates" warning that the OIDC tests do not expect
+  + ''
+    unset SSL_CERT_FILE
   '';
 
   disabledTests = [
@@ -215,6 +222,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The killed shell's stdout does not close in time (TimeoutError)
     "test_killing_a_shell_right_after_its_first_output_kills_its_next_command"
+
+    # The macOS trust store rejects the tests' self-signed CAs in the sandbox
+    # ssl.SSLCertVerificationError: ('OSStatus -26276',)
+    "test_a_trusted_intermediate_anchors_the_server_chain"
+    "test_handshakes_verify_with_cached_anchors"
+    "test_oidc_full_flow_routes_through_https_proxy_with_custom_ca"
+    "test_the_configured_client_certificate_passes_a_server_that_requires_one"
   ];
 
   disabledTestPaths = [
@@ -240,6 +254,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # The installer is run with a PATH restricted to /usr/bin:/bin, where the
     # sandbox provides no `bash`
     "tests/test_install_script.py"
+
+    # Perf tooling: needs `ps` and the unpackaged mistralai-vibe-harness
+    "tests/scripts/perf"
+
+    # Release and build tooling, irrelevant for us
+    # ModuleNotFoundError: No module named 'maturin'
+    "tests/test_maturin_backend.py"
+    "tests/test_release_wheel_tags.py"
+    "tests/test_setup_linux_pyinstaller_build.py"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index d2d79240f7f4..a2b4db00887c 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -2,13 +2,16 @@
   lib,
   stdenv,
   rustPlatform,
+  autoPatchelfHook,
   pkg-config,
   alsa-lib,
+  libpulseaudio,
   aws-lc,
   oniguruma,
   cacert,
   coreutils,
   gitMinimal,
+  python3,
 
   version,
   src,
@@ -21,42 +24,45 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-DQIkrj/grVTh/4K5iSgqGd9gcWfcPhRKFqigmdlHv4s=";
+  cargoHash = "sha256-RDXhp7Mgg6YT2OlPzLSqW0AhjM/JMqZRwvFqKwePG08=";
 
   nativeBuildInputs = [
     pkg-config
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Needed to build `coreaudio-sys` (pulled by `cpal`)
-    rustPlatform.bindgenHook
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
   ];
 
   buildInputs = [
     aws-lc
     oniguruma
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
   ];
 
   env.RUSTONIG_SYSTEM_LIBONIG = true;
 
-  # Fake clipboard tools in the tests call `/bin/cat`, which is absent from the sandbox
+  # Fake tools in the tests call `/bin/cat` and `/bin/sleep`, which are absent from the sandbox
   postPatch = ''
     substituteInPlace \
       tests/isolated/clipboard_linux.rs \
       tests/isolated/clipboard_tmux.rs \
+      tests/isolated/tmux_keys_hint.rs \
       tests/isolated/tmux_mouse.rs \
       tests/isolated/tmux_mouse_hint.rs \
       --replace-fail \
         "/bin/cat" \
         "${lib.getExe' coreutils "cat"}"
+    substituteInPlace tests/isolated/shared_server_force.rs \
+      --replace-fail \
+        "/bin/sleep" \
+        "${lib.getExe' coreutils "sleep"}"
   '';
 
   nativeCheckInputs = [
     # reqwest (sentry) fails to build without CA certificates
     cacert
     gitMinimal
+    # Fake app-server backends in tests/isolated/program_resume.rs
+    python3
   ];
 
   # The `isolated` test target needs one process per test
@@ -99,6 +105,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "vibe-rs"
   ];
 
+  # The vendored miniaudio (voice mode) dlopen()s ALSA or PulseAudio at runtime
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libpulseaudio
+  ];
+
   meta = {
     description = "Rust TUI for Mistral Vibe";
     inherit (meta)
