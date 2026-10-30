From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: enable tests on Linux
Date: Fri, 30 Oct 2026 01:44:30 +0000
Message-ID: <580772.patch.1526c4519221@nixpkgs.nixlore.dev>
In-Reply-To: <580772@nixpkgs.nixlore.dev>
References: <580772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580772/commits/1526c45192218903653e141962f681858995a7a1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests expect `ps` to be ambient, not hardcoded as absolute path;
inject it using `codex-path` to satisfy them.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../by-name/co/codex/nix-package-layout.patch | 14 ----
 .../co/codex/no-daemon_auto_start.patch       | 16 +++-
 pkgs/by-name/co/codex/package.nix             | 76 +++++++++++++++----
 3 files changed, 77 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/co/codex/nix-package-layout.patch b/pkgs/by-name/co/codex/nix-package-layout.patch
index 48cf96851f78..92ed3cfad4b8 100644
--- a/pkgs/by-name/co/codex/nix-package-layout.patch
+++ b/pkgs/by-name/co/codex/nix-package-layout.patch
@@ -1,17 +1,3 @@
-diff --git a/app-server-daemon/src/backend/pid.rs b/app-server-daemon/src/backend/pid.rs
-index 22e34d9..298c989 100644
---- a/app-server-daemon/src/backend/pid.rs
-+++ b/app-server-daemon/src/backend/pid.rs
-@@ -816,8 +816,8 @@ async fn read_process_start_time(pid: u32) -> Result<String> {
-
- #[cfg(unix)]
- async fn read_process_details(pid: u32) -> Result<(String, String)> {
--    let output = Command::new("ps")
-+    let output = Command::new("@ps@")
-         .args(["-p", &pid.to_string(), "-o", "stat=", "-o", "lstart="])
-         .kill_on_drop(true)
-         .output()
-         .await
 diff --git a/app-server-daemon/src/prepare_install.rs b/app-server-daemon/src/prepare_install.rs
 index 290ceae..2c3c966 100644
 --- a/app-server-daemon/src/prepare_install.rs
diff --git a/pkgs/by-name/co/codex/no-daemon_auto_start.patch b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
index ac75c2e55149..551e9d1aabaf 100644
--- a/pkgs/by-name/co/codex/no-daemon_auto_start.patch
+++ b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
@@ -1,6 +1,6 @@
 --- a/features/src/lib.rs
 +++ b/features/src/lib.rs
-@@ -1139,7 +1139,7 @@
+@@ -1237,7 +1237,7 @@
          id: Feature::DaemonAutoStart,
          key: "daemon_auto_start",
          stage: Stage::Stable,
@@ -9,3 +9,17 @@
      },
      FeatureSpec {
          id: Feature::TuiWorkspace,
+--- a/cli/tests/daemon_startup.rs
++++ b/cli/tests/daemon_startup.rs
+@@ -217,9 +217,9 @@
+             if command == "discovered" {
+                 "tui.status_line=[\"model\",\"thread-id\",\"thread-name\"]\nfeatures.daemon_auto_start=false"
+             } else if bedrock_onboarding {
+-                "features.gcp_setup_wizard=false\nfeatures.gateway_setup_wizard=false"
++                "features.daemon_auto_start=true\nfeatures.gcp_setup_wizard=false\nfeatures.gateway_setup_wizard=false"
+             } else {
+-                ""
++                "features.daemon_auto_start=true"
+             },
+             serde_json::to_string(&workspace_path)?,
+             if trust_restart {
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 54d0ae97a9ee..3a5cb760a8bc 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -7,9 +7,13 @@
   installShellFiles,
   alsa-lib,
   aws-lc,
+  bash,
   bubblewrap,
+  cacert,
   clang,
   cmake,
+  coreutils,
+  curl,
   gitMinimal,
   gst_all_1,
   libcap,
@@ -120,7 +124,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package"
     "codex-voice-host"
   ];
-  cargoCheckFlags = [
+  cargoTestFlags = [
     "--package"
     "codex-cli"
     "--package"
@@ -131,12 +135,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "codex-voice-host"
   ];
 
+  checkType = "ci-test";
+  checkFlags = [
+    # WebRTC peer tests require multicast.
+    "--skip=transport::tests::negotiates_real_ordered_channel_over_udp_and_tcp"
+    "--skip=transport::tests::negotiates_after_early_packet_loss_and_slow_tcp_connect"
+    "--skip=transport::tests::rejects_excess_or_invalid_candidates_before_mutating_peer"
+    "--skip=transport::tests::invalid_answer_is_redacted_and_peer_can_close"
+    "--skip=devices::capture_worker::tests::capture_reaches_remote_rtp_and_mute_discards_queued_and_partial_audio"
+
+    # Assume a development build.
+    "--skip=packaged_daemon_"
+  ];
+
   patches = [
     # Allow declared store links through daemon package validation.
     (replaceVars ./nix-package-layout.patch {
-      ps = lib.getExe ps;
       packageLinkRoots = lib.concatStringsSep ":" (
-        [ (toString (lib.getBin ripgrep)) ]
+        [
+          (toString (lib.getBin ps))
+          (toString (lib.getBin ripgrep))
+        ]
         ++ lib.optionals stdenv.hostPlatform.isLinux [ (toString (lib.getBin bubblewrap)) ]
         ++ lib.optionals supportsVoice (map toString voiceRuntimeRoots)
       );
@@ -157,6 +176,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace Cargo.toml \
       --replace-fail 'lto = "thin"' "" \
       --replace-fail 'codegen-units = 4' ""
+
+    substituteInPlace utils/cargo-bin/src/executable.rs \
+      --replace-fail '/bin/cp' '${lib.getExe' coreutils "cp"}'
+    substituteInPlace cli/tests/exec_server.rs \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+    substituteInPlace cli/tests/exec_server/pid_namespace_tests.rs \
+      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}' \
+      --replace-fail '/bin/bash' '${lib.getExe bash}'
+    substituteInPlace cli/tests/shared_sandbox_launcher.rs \
+      --replace-fail '/usr/bin/true' '${lib.getExe' coreutils "true"}' \
+      --replace-fail '/usr/bin/yes' '${lib.getExe' coreutils "yes"}'
+    substituteInPlace cli/tests/app_server_daemon.rs \
+      --replace-fail '/bin/false' '${lib.getExe' coreutils "false"}'
+    substituteInPlace cli/tests/app_server_daemon{,/support}.rs \
+      --replace-fail '/bin/ps' '${lib.getExe ps}'
+
+    # Upstream Doctor snapshots were recorded with version 0.0.0.
+    substituteInPlace cli/tests/snapshots/doctor_enterprise_network__network_only{,_config_failure}_human_output.snap \
+      --replace-fail 'Codex Doctor v0.0.0' 'Codex Doctor v${finalAttrs.version}'
   '';
 
   nativeBuildInputs = [
@@ -216,13 +254,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_CFLAGS_LINK = "-fuse-ld=${lib.getExe' lld "ld64.lld"}";
   };
 
-  # NOTE: part of the test suite requires access to networking, local shells,
-  # apple system configuration, etc. since this is a very fast moving target
-  # (for now), with releases happening every other day, constantly figuring out
-  # which tests need to be skipped, or finding workarounds, was too burdensome,
-  # and in practice not adding any real value. this decision may be reversed in
-  # the future once this software stabilizes.
-  doCheck = false;
+  doCheck = stdenv.hostPlatform.isLinux;
+
+  preCheck = ''
+    # Match upstream CI's thread stack size.
+    export RUST_MIN_STACK=8388608
+
+    # Reduce memory use peak due to excessive parallel linking.
+    export NIX_BUILD_CORES=$(( NIX_BUILD_CORES > 2 ? 2 : NIX_BUILD_CORES ))
+  '';
+
+  nativeCheckInputs = [
+    bubblewrap
+    # HTTP clients validate SSL_CERT_FILE even when talking to local test servers.
+    cacert
+    curl
+    ps
+  ];
 
   # codex-voice-host is moved out of bin/ before fixup; strip it too, or its
   # debug info keeps gcc and glibc.dev in the runtime closure.
@@ -231,9 +279,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "codex-resources"
   ];
 
-  # Metadata enables voice package discovery even without a daemon.
-  # Patch ps and package rg/bwrap directly: a wrapper fails the daemon's
-  # staged-vs-running executable content check.
+  # Keep the entrypoint unwrapped for daemon executable identity checks.
+  # Metadata also enables voice package discovery without a daemon.
   postInstall = ''
     install -Dm444 \
       ${
@@ -250,8 +297,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       } \
       $out/codex-package.json
 
-    # Daemon validation requires packaged rg/bwrap despite their PATH fallback.
+    # Codex prepends this directory to PATH during startup.
     install -d $out/codex-path
+    ln -s ${lib.getExe ps} $out/codex-path/ps
     ln -s ${lib.getExe ripgrep} $out/codex-path/rg
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
