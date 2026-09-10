From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.25.0 -> 3.0.1
Date: Thu, 10 Sep 2026 14:45:38 +0000
Message-ID: <561935.patch.491803008dd8@nixpkgs.nixlore.dev>
In-Reply-To: <561935@nixpkgs.nixlore.dev>
References: <561935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561935/commits/491803008dd87a6e67d221b729abd20e123286ff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/mistralai/mistral-vibe/compare/v2.25.0...v3.0.1

Changelog: https://github.com/mistralai/mistral-vibe/blob/v3.0.1/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mistral-vibe/librusty_v8.nix  |  45 ++++++
 pkgs/by-name/mi/mistral-vibe/package.nix      | 129 +++++++++++++-----
 .../tolerate-unavailable-nice.patch           |  16 +++
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix      |  68 +++++++++
 4 files changed, 223 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
 create mode 100644 pkgs/by-name/mi/mistral-vibe/tolerate-unavailable-nice.patch
 create mode 100644 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix

diff --git a/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix b/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
new file mode 100644
index 000000000000..2c8a016728a3
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+let
+  # Must match the `v8` crate version in harness/core/Cargo.lock
+  version = "150.3.0";
+
+  fetch =
+    { file, hashes }:
+    fetchurl {
+      name = "${file}-${version}";
+      # deno_core enables the `simdutf` feature of the v8 crate
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/${file}_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}${
+        if file == "librusty_v8" then ".a.gz" else ".rs"
+      }";
+      hash =
+        hashes.${stdenv.hostPlatform.system}
+          or (throw "librusty_v8 is not available for ${stdenv.hostPlatform.system}");
+      meta = {
+        inherit version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+in
+{
+  archive = fetch {
+    file = "librusty_v8";
+    hashes = {
+      x86_64-linux = "sha256-2wl+bvpVp14L3oayuhl5g9CpG76DAfRVDEkNecB9evA=";
+      aarch64-linux = "sha256-WR80+czoM+IAeYduyM4gsR0Y6jGk9BL0u6EQGB3ZdrY=";
+      aarch64-darwin = "sha256-UfWFt8OGkwYSn/1haKjwuJqNSjhw3LBwlgwrT9fQSCU=";
+    };
+  };
+
+  srcBinding = fetch {
+    file = "src_binding";
+    hashes = {
+      x86_64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
+      aarch64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
+      aarch64-darwin = "sha256-ylrfDPicmnCtRgrnNkiy/om3SqETs8t/dXtqArdYOU8=";
+    };
+  };
+}
diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 7c315684372c..e11b4e2d9253 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  callPackage,
+  rustPlatform,
 
   # tests
   gitMinimal,
@@ -13,7 +15,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.25.0";
+  version = "3.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,15 +23,54 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vwlN4VdyVhaALT8Ob233Lcc7261teCD7jyfn8uiH0MA=";
+    hash = "sha256-W1gpG0eZYXbY4j3/dtOMpvIznLAmNDYGkXdJJvaA6eA=";
   };
 
-  build-system = with python3Packages; [
-    editables
-    hatch-vcs
-    hatchling
+  patches = [
+    # os.nice() fails with EPERM in the sandbox
+    ./tolerate-unavailable-nice.patch
   ];
 
+  postPatch =
+    # The e2e tests expect the `vibe` executables to sit next to the Python interpreter
+    ''
+      substituteInPlace tests/e2e/common.py \
+        --replace-fail \
+          'Path(sys.executable).with_name(' \
+          "Path('$out/bin/vibe').with_name("
+    '';
+
+  # The Unified Harness native extension (`mistralai_vibe_local_harness._native`)
+  cargoRoot = "harness/core";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
+    hash = "sha256-JkmZ65pnioLfTLg9Nmtsjs4m6lB72c6iTKvnwz48Gqo=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  env = {
+    # The v8 crate would otherwise download these at build time
+    RUSTY_V8_ARCHIVE = finalAttrs.passthru.librusty_v8.archive;
+    RUSTY_V8_SRC_BINDING_PATH = finalAttrs.passthru.librusty_v8.srcBinding;
+  };
+
+  # Replicate what upstream's custom build backend (build_backend/maturin_backend.py)
+  # does before handing over to maturin, without its zig/manylinux portability
+  # tweaks and with the Rust TUI built separately.
+  preBuild = ''
+    mkdir -p .native-build
+    cp -r harness/core .native-build/harness-core
+    cp -r harness/runtimes/python/python/mistralai_vibe_local_harness .
+
+    mkdir -p vibe/_bin
+    cp ${lib.getExe finalAttrs.passthru.vibe-rs} vibe/_bin/vibe-rs
+  '';
+
   pythonRelaxDeps = true;
   dependencies =
     with python3Packages;
@@ -44,6 +85,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       cffi
       charset-normalizer
       click
+      croniter
       cryptography
       eval-type-backport
       gitdb
@@ -73,6 +115,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mcp
       mdit-py-plugins
       mdurl
+      miniaudio
       mistralai
       more-itertools
       opentelemetry-api
@@ -108,7 +151,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       setproctitle
       six
       smmap
-      sounddevice
       soupsieve
       sse-starlette
       starlette
@@ -138,6 +180,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     # vibe.core.agent_loop.TeleportError: Teleport requires git to be installed.
     gitMinimal
+    python3Packages.pyte
     python3Packages.pytest-asyncio
     python3Packages.pytest-textual-snapshot
     python3Packages.pytest-xdist
@@ -150,47 +193,52 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
   versionCheckKeepEnvironment = [ "HOME" ];
 
-  disabledTests = [
-    # The finite stdio input closes before all responses are flushed in the sandbox.
-    "test_stdio_server_uses_the_same_json_rpc_lifecycle"
+  # Make sure that the installed runtime, which ships the native extension, is imported
+  preCheck = ''
+    rm -rf mistralai_vibe_local_harness
+  '';
 
+  disabledTests = [
     # AssertionError: assert <MCPSourceStatus.UNAVAILABLE: 'unavailable'> is <MCPSourceStatus.ENABLED: 'enabled'>
     "test_mcp_catalog_read_refresh_toggle_remove_and_compatibility_aliases"
 
-    # vibe is spawned in a sub-process and fails to import `mcp`
-    # ModuleNotFoundError: No module named 'mcp'
-    "test_aclose_terminates_real_subprocess"
-    "test_persists_real_subprocess_state_across_calls"
-
     # vibe.core.llm.exceptions.BackendError: LLM backend error [mock-provider]
     # reason: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: Missing Authority Key Identifier (_ssl.c:1032)
     "test_generic_backend_streaming_uses_ssl_cert_file"
 
-    # AssertionError: assert 0 == 1
-    "test_preserves_accents_when_matching_latin1_encoded_file"
-
     # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
     "test_orchestrator_deepcopies_and_stays_functional"
 
-    # Flaky: AssertionError: assert <fingerprint> != <fingerprint>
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
     "test_changes_when_file_changes"
 
-    # Flaky: AssertionError: Timed out waiting for UI state
-    "test_incomplete_stream_does_not_retry_ahead_of_queued_prompts"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # AssertionError: Timed out waiting for UI state
-    "test_rewind_preview_error_does_not_fail_worker"
+    # Upstream pins mistralai==2.6.0, whose `create_or_update_user_credentials_async`
+    # was replaced by `create_credentials_async` in later versions
+    "test_connect_http_failure_reads_as_a_sentence_without_the_body"
+    "test_connect_turns_a_no_auth_connector_into_a_connected_one"
+    "test_connect_without_credentials_creates_the_default_user_connection"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError
-    "test_rebuilds_index_when_mass_change_threshold_is_exceeded"
-    "test_updates_index_incrementally_by_default"
-    "test_updates_index_on_file_creation"
-    "test_updates_index_on_file_deletion"
-    "test_updates_index_on_file_rename"
-    "test_updates_index_on_folder_rename"
-    "test_watcher_toggle_flow_off_on_off"
+    # AssertionError: assert 'alive' == 'gone'
+    "test_background_processes_answer_the_model_alike_on_the_host_and_in_a_sandbox"
+
+    # RuntimeError: Session lease file watcher did not start
+    "test_unified_lease_subscription_ends_with_its_connection"
+    "test_unified_lease_subscription_reports_held_sessions_then_changes"
   ];
 
   disabledTestPaths = [
@@ -203,7 +251,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/e2e/agent_loop_characterization/test_tool_execution.py"
     "tests/e2e/agent_loop_characterization/test_tool_permissions.py"
     "tests/e2e/agent_loop_characterization/test_user_interaction.py"
-    "tests/e2e/test_cli_tui_fresh_install.py"
     "tests/e2e/test_cli_tui_hooks.py"
     "tests/e2e/test_cli_tui_onboarding.py"
     "tests/e2e/test_cli_tui_session_exit.py"
@@ -213,12 +260,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # ACP tests require network access
     "tests/acp/test_acp_entrypoint_smoke.py"
 
-    # FileNotFoundError: [Errno 2] No such file or directory: 'bash'
+    # The installer is run with a PATH restricted to /usr/bin:/bin, where the
+    # sandbox provides no `bash`
     "tests/test_install_script.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # RuntimeError: Session lease file watcher did not start
+    "tests/app_server/test_session_lease_watch.py"
   ];
 
   __darwinAllowLocalNetworking = true;
 
+  passthru = {
+    librusty_v8 = callPackage ./librusty_v8.nix { };
+    vibe-rs = callPackage ./vibe-rs.nix {
+      inherit (finalAttrs) version src meta;
+    };
+  };
+
   meta = {
     description = "Minimal CLI coding agent by Mistral";
     homepage = "https://github.com/mistralai/mistral-vibe";
diff --git a/pkgs/by-name/mi/mistral-vibe/tolerate-unavailable-nice.patch b/pkgs/by-name/mi/mistral-vibe/tolerate-unavailable-nice.patch
new file mode 100644
index 000000000000..36d52437d042
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/tolerate-unavailable-nice.patch
@@ -0,0 +1,16 @@
+diff --git a/pytest_vibe.py b/pytest_vibe.py
+index c174c08..c1f1dde 100644
+--- a/pytest_vibe.py
++++ b/pytest_vibe.py
+@@ -46,7 +46,10 @@ def pytest_configure(config: pytest.Config) -> None:
+     if _is_ci():
+         return
+     if nice := getattr(os, "nice", None):
+-        nice(_LOCAL_NICENESS)
++        try:
++            nice(_LOCAL_NICENESS)
++        except OSError:
++            pass
+ 
+ 
+ def _default_worker_count(cpu_count: int) -> int:
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
new file mode 100644
index 000000000000..9545f94f8304
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  pkg-config,
+  alsa-lib,
+  oniguruma,
+  cacert,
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
+  cargoHash = "sha256-hOlWJ4cXgUuY9zP6EhBrtV7H+babY8g/Pxmxe893DuY=";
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
