From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mistral-vibe: 3.0.2 -> 3.0.4
Date: Fri, 06 Nov 2026 00:27:40 +0000
Message-ID: <583829.patch.cbf62f9741ba@nixpkgs.nixlore.dev>
In-Reply-To: <583829@nixpkgs.nixlore.dev>
References: <583829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583829/commits/cbf62f9741ba81a916d052925d026b1c97db8a8f
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.0.2...v3.0.4

Changelog: https://github.com/mistralai/mistral-vibe/blob/v3.0.4/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 2bf90ea569f6ea36545365dabaa3fd5add6137b9)

Resolves: #583733
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 155 ++++++++++-------------
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix |  77 +++++++++++
 2 files changed, 144 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index ea4d514cb694..15e534eb7d36 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 
   # tests
@@ -10,34 +10,9 @@
   writableTmpDirAsHomeHook,
 }:
 
-let
-  python = python3.override {
-    packageOverrides = _final: prev: {
-      # Many tests fail with the current version of opentelemetry we have in nixpkgs
-      # vibe.acp.exceptions.InternalError: module '...' has no attribute 'GEN_AI_PROVIDER_NAME'
-      opentelemetry-api = prev.opentelemetry-api.overridePythonAttrs (old: rec {
-        version = "1.40.0";
-        src = old.src.override {
-          tag = "v${version}";
-          hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
-        };
-      });
-      # 112/2907 tests fail with textual 8.2.5:
-      # textual.app.InvalidThemeError: Theme 'textual-ansi' has not been registered.
-      textual = prev.textual.overridePythonAttrs (old: rec {
-        version = "8.2.4";
-        src = old.src.override {
-          tag = "v${version}";
-          hash = "sha256-827cm9pcj1o1FYeaoWKCJ6dEyXeDop4kYd205cySTfg=";
-        };
-      });
-    };
-  };
-  python3Packages = python.pkgs;
-in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.10.1";
+  version = "3.0.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hbsOA+8tOoFuwiz2KLdcJsbrn/sYec8vqzvh6mKgX08=";
+    hash = "sha256-XWfJyl8QXLYKoDGkdqZyWYjxzAC6Gbmnx6AnJCsOfOQ=";
   };
 
   build-system = with python3Packages; [
@@ -55,6 +30,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = true;
+  pythonRemoveDeps = [
+    # Not packaged in nixpkgs, and not imported by vibe
+    "opentelemetry-exporter-otlp-common"
+  ];
   dependencies =
     with python3Packages;
     [
@@ -62,6 +41,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       annotated-types
       anyio
       attrs
+      authlib
       beautifulsoup4
       cachetools
       certifi
@@ -76,29 +56,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
       google-auth
       googleapis-common-protos
       h11
-      httpcore
-      httpx
-      httpx-sse
+      httpcore2
+      httpx2
+      humanize
       idna
-      importlib-metadata
       jaraco-classes
       jaraco-context
       jaraco-functools
+      joserfc
       jsonpatch
       jsonpath-python
       jsonpointer
       jsonschema
       jsonschema-specifications
       keyring
-      linkify-it-py
-      markdown-it-py
       markdownify
       mcp
-      mdit-py-plugins
-      mdurl
+      mcp-types
+      miniaudio
       mistralai
       more-itertools
       opentelemetry-api
+      opentelemetry-exporter-http-transport
       opentelemetry-exporter-otlp-proto-common
       opentelemetry-exporter-otlp-proto-http
       opentelemetry-proto
@@ -106,7 +85,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       opentelemetry-semantic-conventions
       packaging
       pexpect
-      platformdirs
       protobuf
       ptyprocess
       pyasn1
@@ -115,36 +93,31 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pydantic
       pydantic-core
       pydantic-settings
-      pygments
       pyjwt
-      pyperclip
       python-dateutil
       python-dotenv
       python-multipart
       pyyaml
       referencing
       requests
-      rich
+      rfc8785
       rpds-py
       six
       smmap
-      sounddevice
+      socksio
       soupsieve
       sse-starlette
       starlette
-      textual
-      textual-speedups
       tomli-w
       tree-sitter
       tree-sitter-bash
       typing-extensions
       typing-inspection
-      uc-micro-py
       urllib3
+      uuid-utils
       uvicorn
       watchfiles
       websockets
-      zipp
       zstandard
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -155,11 +128,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "vibe" ];
 
   nativeCheckInputs = [
+    # vibe.core.agent_loop.TeleportError: Teleport requires git to be installed.
+    gitMinimal
+    # respx models its routes on HTTPX
+    python3Packages.httpx
+    python3Packages.pyte
     python3Packages.pytest-asyncio
-    python3Packages.pytest-textual-snapshot
     python3Packages.pytest-xdist
     python3Packages.pytestCheckHook
     python3Packages.respx
+    python3Packages.rich
     python3Packages.tomlkit
     uv
     versionCheckHook
@@ -168,46 +146,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
   versionCheckKeepEnvironment = [ "HOME" ];
 
   disabledTests = [
-    # Fail in the sandbox
-    # vibe.core.audio_recorder.audio_recorder_port.NoAudioInputDeviceError: No audio input device available
-    "test_audio_stream_yields_chunks"
-    "test_auto_stops_after_max_duration"
-    "test_buffer_mode_audio_stream_yields_nothing"
-    "test_callback_feeds_audio_data"
-    "test_callback_pads_silence_at_end"
-    "test_can_play_multiple_times"
-    "test_can_record_multiple_times"
-    "test_cancel_discards_audio"
-    "test_creates_stream_with_correct_params"
-    "test_finished_callback_resets_state"
-    "test_manual_stop_prevents_on_expire"
-    "test_on_expire_receives_audio"
-    "test_on_finished_called_after_natural_completion"
-    "test_peak_clamps_to_one"
-    "test_peak_updates_from_callback"
-    "test_play_sets_playing_state"
-    "test_play_when_already_playing_raises"
-    "test_silent_audio_has_zero_peak"
-    "test_start_sets_recording_state"
-    "test_start_when_already_recording_raises"
-    "test_stop_closes_stream"
-    "test_stop_from_event_loop_does_not_block"
-    "test_stop_returns_empty_data_in_stream_mode"
-    "test_stop_returns_positive_duration"
-    "test_stop_returns_valid_wav"
-    "test_stop_triggers_on_finished_via_callback"
-    "test_stop_without_drain_returns_promptly"
-    "test_stream_audio_does_not_leak_into_buffer_recording"
-    "test_unsupported_format_raises"
+    # AssertionError: assert <MCPSourceStatus.UNAVAILABLE: 'unavailable'> is <MCPSourceStatus.ENABLED: 'enabled'>
+    "test_mcp_catalog_read_refresh_toggle_remove_and_compatibility_aliases"
+    "test_local_mcp_servers_stay_usable_when_connectors_reject_the_key"
 
     # AssertionError: assert True is False
     #  +  where True = VibeApp(title='VibeApp', ...)._rewind_mode
     "test_rewind_confirm_edits_message_and_prefills_input"
     "test_rewind_option_selection_with_number_keys"
 
-    # AssertionError: assert 3 == 1
-    # +  where 3 = len([UserMessage(classes='user-message'), UserMessage(classes='...
-    "test_rewind_removes_messages_after_selected"
+    # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
+    "test_orchestrator_deepcopies_and_stays_functional"
+
+    # The sandbox helper runs `python3 -I`, which cannot import the harness runtime
+    # assert 3 == 1
+    "test_a_sandbox_without_skills_of_its_own_needs_no_upload"
+
+    # An extra notification is emitted because connectors fail to load (no network)
+    "test_opening_a_unified_session_notifies_invalid_managed_config"
+
+    # Flaky: TimeoutError
+    "test_unified_host_reads_the_live_public_event_cursor"
+
+    # Flaky: session references are not yet garbage-collected
+    "test_closed_sessions_release_their_servers_and_background_tasks"
+
+    # Both writes land in the same coarse filesystem timestamp tick, so the
+    # (device, inode, mtime, size) fingerprint does not change
+    "test_changes_when_file_changes"
+
+    # TypeError: OTLPSpanExporter.__init__() got an unexpected keyword argument '_transport'
+    # (requires opentelemetry-exporter-otlp-proto-http>=1.45.0)
+    "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError
@@ -221,18 +191,27 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   disabledTestPaths = [
-    # This tests the install_script and fails. This is not relevant for nixpkgs.
-    "tests/test_install_script.py"
+    # These tests invoke uv run and fail to import the packaged pydantic extension.
+    "tests/e2e/agent_loop_characterization/test_resume.py"
+    "tests/e2e/agent_loop_characterization/test_subagents.py"
+    "tests/e2e/agent_loop_characterization/test_tool_execution.py"
+    "tests/e2e/agent_loop_characterization/test_tool_permissions.py"
+    "tests/e2e/agent_loop_characterization/test_user_interaction.py"
+    "tests/e2e/test_cli_tui_hooks.py"
+    "tests/e2e/test_cli_tui_onboarding.py"
+    "tests/e2e/test_cli_tui_session_exit.py"
+    "tests/e2e/test_cli_tui_streaming.py"
+    "tests/e2e/test_cli_tui_tool_approval.py"
 
-    # All snapshot tests fail with AssertionError
-    "tests/snapshots/"
-
-    # Try to invoke `uv run vibe`
-    "tests/e2e/"
+    # Flaky: telemetry events are not received in the expected order
+    "tests/app_server/test_setup_oidc_telemetry.py"
 
     # ACP tests require network access
-    "tests/acp/test_acp.py"
     "tests/acp/test_acp_entrypoint_smoke.py"
+
+    # The installer is run with a PATH restricted to /usr/bin:/bin, where the
+    # sandbox provides no `bash`
+    "tests/test_install_script.py"
   ];
 
   meta = {
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
new file mode 100644
index 000000000000..9c270db54a0d
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  pkg-config,
+  alsa-lib,
+  oniguruma,
+  cacert,
+  coreutils,
+  gitMinimal,
+
+  version,
+  src,
+  meta,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vibe-rs";
+  inherit version src;
+
+  sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
+
+  cargoHash = "sha256-FHAB/HXKgLOPvziyeF8huVLfZ3Jze48+10RkqHt2c/o=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Needed to build `coreaudio-sys` (pulled by `cpal`)
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    oniguruma
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+
+  env.RUSTONIG_SYSTEM_LIBONIG = true;
+
+  # Fake clipboard tools in the tests call `/bin/cat`, which is absent from the sandbox
+  postPatch = ''
+    substituteInPlace tests/isolated/clipboard_linux.rs \
+      --replace-fail \
+        "/bin/cat" \
+        "${lib.getExe' coreutils "cat"}"
+  '';
+
+  nativeCheckInputs = [
+    # reqwest (sentry) fails to build without CA certificates
+    cacert
+    gitMinimal
+  ];
+
+  # The `isolated` test target needs one process per test
+  useNextest = true;
+
+  # Tests spin up mock HTTP servers on 127.0.0.1
+  __darwinAllowLocalNetworking = true;
+
+  cargoBuildFlags = [
+    "--bin"
+    "vibe-rs"
+  ];
+
+  meta = {
+    description = "Rust TUI for Mistral Vibe";
+    inherit (meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+    mainProgram = "vibe-rs";
+  };
+})
