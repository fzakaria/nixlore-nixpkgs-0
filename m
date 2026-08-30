From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixception, nixceptionHook: init at v0.5.0
Date: Sun, 30 Aug 2026 19:52:42 +0000
Message-ID: <558150.patch.a7687246ba71@nixpkgs.nixlore.dev>
In-Reply-To: <558150@nixpkgs.nixlore.dev>
References: <558150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558150/commits/a7687246ba71009aa5c462d81b7bbf0c840688f4
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package nixception, and provide a build hook to use it in builds.
Also adds a trivial test to check that everything works as expected.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/ni/nixception/package.nix        |  63 ++++++++
 .../nixceptionHook/nixception-setup-hook.sh   | 146 ++++++++++++++++++
 pkgs/by-name/ni/nixceptionHook/package.nix    | 112 ++++++++++++++
 3 files changed, 321 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixception/package.nix
 create mode 100644 pkgs/by-name/ni/nixceptionHook/nixception-setup-hook.sh
 create mode 100644 pkgs/by-name/ni/nixceptionHook/package.nix

diff --git a/pkgs/by-name/ni/nixception/package.nix b/pkgs/by-name/ni/nixception/package.nix
new file mode 100644
index 000000000000..081d7ce728e7
--- /dev/null
+++ b/pkgs/by-name/ni/nixception/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  nlohmann_json,
+}:
+let
+  src = fetchFromGitHub {
+    owner = "layus";
+    repo = "nixception";
+    rev = "v0.5.0";
+    fetchSubmodules = true;
+    hash = "sha256-tjIhrGhsrmBTJ1OD/Fxao7z9+wn2JCE1S8ggYQIH9Ek=";
+  };
+
+  # Nixception relies on a runner derivation that must be built from its own
+  # tree. We build it here and pass it below.
+  runner = stdenv.mkDerivation {
+    name = "nixception-runner";
+    src = "${src}/tools/runner";
+    buildInputs = [ nlohmann_json ];
+    meta = with lib; {
+      description = "C++ runner for nixception REAPI action derivations";
+      platforms = platforms.linux;
+    };
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixception";
+  version = "0.5.0";
+  __structuredAttrs = true;
+  inherit src;
+  cargoHash = "sha256-Nqv1dwh//Ph6CUIK73n3/NVuoSt0RGjpxKL0mjG0stc=";
+
+  # Version override (no git repo).
+  env.NIXCEPTION_VERSION = "v${finalAttrs.version}";
+
+  # Wire the runner into the binary.
+  env.NIXCEPTION_RUNNER_OUT = "${runner.out}";
+  env.NIXCEPTION_RUNNER_DRV = "${
+    # Plain `runner.drvPath` trips restricted eval in CI.
+    # We "only" need the .drv itself, not the full input closure.
+    builtins.unsafeDiscardOutputDependency runner.drvPath
+  }";
+
+  # For convenience.
+  passthru.runner = runner;
+
+  meta = with lib; {
+    description = "Remote execution API endpoint that builds every action as a Nix derivation";
+    homepage = "https://github.com/layus/nixception";
+    # The nixception sources are Apache-2.0 (based on the last Apache-licensed
+    # NativeLink commit); the binary also statically links the GPL-3.0
+    # nix-compat crate from tvix.
+    license = with licenses; [
+      asl20
+      gpl3Only
+    ];
+    maintainers = with maintainers; [ layus ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ni/nixceptionHook/nixception-setup-hook.sh b/pkgs/by-name/ni/nixceptionHook/nixception-setup-hook.sh
new file mode 100644
index 000000000000..d79bd50e84aa
--- /dev/null
+++ b/pkgs/by-name/ni/nixceptionHook/nixception-setup-hook.sh
@@ -0,0 +1,146 @@
+# Setup hook for the nixception package.
+# ======================================
+#
+# It registers one extra phase: nixceptionStartPhase, registered via
+# preConfigurePhases; starts the nixception server and waits until it is ready
+# to accept connections on 127.0.0.1:50051.  The server is stopped by hooking
+# into stdenv's failureHook and exitHook, which are called by exitHandler (the
+# EXIT trap) on failure and success respectively.
+#
+# The phase is registered before configurePhase (rather than before buildPhase)
+# because some build systems (e.g. CMake) probe the compiler during configure.
+# When the compiler is wrapped by recc, the nixception server must already be
+# listening or those probes will fail with connection-refused errors.
+#
+# ── Verbosity ────────────────────────────────────────────────────────────────
+#
+# By default the hook runs in quiet mode: the nixception server's output is
+# sent to a log file and lifecycle messages are suppressed.  Set
+# NIXCEPTION_VERBOSE=1 in the build environment to get all the debug messages
+#
+# On build *failure* the server log is always dumped to stderr regardless of
+# the verbosity setting, so you can still debug without re-running.
+#
+# ── Shutdown ─────────────────────────────────────────────────────────────────
+#
+# stdenv's exitHandler (set as the EXIT trap before any setup hook runs) calls:
+#   runHook failureHook   – on non-zero exit
+#   runHook exitHook      – on clean exit
+#
+# We append our stop command to both hooks so the server is always torn down,
+# whether the build succeeds or fails.
+#
+# ── Extra sandbox tools ──────────────────────────────────────────────────────
+#
+# To make extra tools available inside the reapi-action sandbox, export
+# NIXCEPTION_EXTRA_SANDBOX_PATHS (colon-separated /nix/store/… paths) in the
+# build environment *before* this phase runs.
+
+# shellcheck shell=bash
+
+# Helper: print a message only in verbose mode.
+_nixception_log() {
+    if [ "${NIXCEPTION_VERBOSE:-0}" = "1" ]; then
+        echo "nixception-hook: $*" >&2
+    fi
+}
+
+_nixception_pid=
+_nixception_logfile=
+
+_nixceptionStop() {
+    _nixception_log "stopping server (pid $_nixception_pid)..."
+    kill "$_nixception_pid" 2>/dev/null || true
+    wait "$_nixception_pid" 2>/dev/null || true
+
+    # Print timing summary
+    if [ -s "$NIXCEPTION_STATS_FILE" ]; then
+        echo '' >&2
+        echo 'nixception-hook: ── timing statistics ──' >&2
+        cat "$NIXCEPTION_STATS_FILE" >&2
+    else
+        _nixception_log "no timing statistics available"
+    fi
+    rm -f "$NIXCEPTION_STATS_FILE"
+}
+
+_nixceptionFailStop() {
+    _nixceptionStop
+
+    # In quiet mode, dump the server log on failure so the user can debug
+    # without re-running in verbose mode.
+    if [ "${NIXCEPTION_VERBOSE:-0}" != "1" ] && [ -s "$_nixception_logfile" ]; then
+        echo '' >&2
+        echo 'nixception-hook: ── server log (last 200 lines) ──' >&2
+        tail -n 200 "$_nixception_logfile" >&2
+        echo 'nixception-hook: ── end of server log ──' >&2
+        echo '(set NIXCEPTION_VERBOSE=1 for full real-time output)' >&2
+    fi
+    rm -f "$_nixception_logfile"
+}
+
+# Clean exit: just stop the server (and remove the log file).
+_nixceptionCleanStop() {
+    _nixceptionStop
+    rm -f "$_nixception_logfile"
+}
+
+nixceptionStartPhase() {
+    # ── Sanity-check: recursive-nix socket ───────────────────────────────────
+    # The Nix daemon socket is exposed at /build/.nix-socket when the sandbox
+    # is started with the recursive-nix system feature.  Fail fast so the
+    # error is obvious rather than a cryptic connection-refused from nixception.
+    test -S /build/.nix-socket || {
+        echo "nixception-hook: FAIL: recursive-nix daemon socket not found" \
+            '– is requiredSystemFeatures = ["recursive-nix"] set?' >&2
+        exit 1
+    }
+
+    local _verbose="${NIXCEPTION_VERBOSE:-0}"
+
+    # Stats file
+    export NIXCEPTION_STATS_FILE
+    NIXCEPTION_STATS_FILE="$(mktemp -p /build nixception-stats.XXXXXX)"
+
+    # Server log file (used in quiet mode)
+    _nixception_logfile="$(mktemp -p /build nixception-server.log.XXXXXX)"
+
+    # Verbosiy
+    # In verbose mode the default RUST_LOG level is "info" and server output is
+    # timestamped and forwarded to stderr.  In quiet mode the level drops to
+    # "warn" and output goes to a log file that is only shown on failure.
+    # If the caller already set RUST_LOG we never override it.
+    local _rust_log
+    if [ -n "${RUST_LOG:-}" ]; then
+        _rust_log="$RUST_LOG"
+    elif [ "$_verbose" = "1" ]; then
+        _rust_log="info"
+    else
+        _rust_log="warn"
+    fi
+
+    # Start the server
+    _nixception_log "starting nixception server..."
+    if [ "$_verbose" = "1" ]; then
+        RUST_LOG="$_rust_log" \
+            RUST_BACKTRACE=1 \
+            @nixception@/bin/nixception \
+            > >(@moreutils@/bin/ts -s '[nixception] %H:%M:%.S' >&2) 2>&1 &
+    else
+        RUST_LOG="$_rust_log" \
+            RUST_BACKTRACE=1 \
+            @nixception@/bin/nixception \
+            > "$_nixception_logfile" 2>&1 &
+    fi
+    _nixception_pid=$!
+
+    # Register exit hooks
+    exitHook+=$'\n_nixceptionCleanStop\n'
+    failureHook+=$'\n_nixceptionFailStop\n'
+
+    # Wait for the server to be ready
+    @wait4x@/bin/wait4x tcp 127.0.0.1:50051 --timeout 30s --quiet
+    _nixception_log "server is ready (pid $_nixception_pid)"
+}
+
+preConfigurePhases="${preConfigurePhases:-} nixceptionStartPhase"
diff --git a/pkgs/by-name/ni/nixceptionHook/package.nix b/pkgs/by-name/ni/nixceptionHook/package.nix
new file mode 100644
index 000000000000..35ce091e7198
--- /dev/null
+++ b/pkgs/by-name/ni/nixceptionHook/package.nix
@@ -0,0 +1,112 @@
+# tools/nixception-hook.nix
+#
+# A setup hook that starts a nixception remote-execution server before the
+# build phase and stops it afterwards.  Consumers add it to nativeBuildInputs:
+#
+#   nativeBuildInputs = [ nixceptionHook ];
+#
+# See ./nixception-setup-hook.sh for details.
+
+{
+  lib,
+  stdenv,
+  nixception,
+  nixceptionHook,
+  buildbox,
+  wait4x,
+  moreutils,
+  makeSetupHook,
+  runCommandLocal,
+  shellcheck,
+}:
+let
+  # ── Pure packaging check ──────────────────────────────────────────────────
+  # No recursive-nix, no running server: just assert the installed hook script
+  # is well-formed.  Runs in ordinary CI.
+  packaging-check =
+    runCommandLocal "nixception-hook-test"
+      {
+        nativeBuildInputs = [ shellcheck ];
+        installedHook = "${nixceptionHook}/nix-support/setup-hook";
+      }
+      ''
+        # Every @token@ substitution must be resolved (no literal @…@ left)
+        if grep -oE '@[a-zA-Z0-9_]+@' "$installedHook"; then
+          echo "FAIL: unresolved substitution token(s) remain in the setup hook"; exit 1
+        fi
+
+        # Shellcheck
+        # SC2148: no shebang. Setup hooks are sourced by stdenv, not executed.
+        if ! shellcheck --shell=bash --exclude=SC2148 "$installedHook"; then
+          echo "FAIL: shellcheck reported problems"; exit 1
+        fi
+
+        touch $out
+      '';
+
+  # ── Runtime smoke test (recursive-nix gated) ─────────────────────────────
+  # Actually adds the hook to a build, lets it start the nixception server,
+  # routes one trivial C compile through it via `recc` and checks result.
+  smoke-test = stdenv.mkDerivation {
+    name = "nixception-hook-smoke-test";
+    dontUnpack = true;
+    nativeBuildInputs = [
+      nixceptionHook
+      buildbox
+    ];
+    requiredSystemFeatures = [ "recursive-nix" ];
+
+    # Point recc at the server the hook starts (recc otherwise defaults to
+    # localhost:8085 for CAS / action cache).
+    RECC_INSTANCE = "main";
+    RECC_SERVER = "127.0.0.1:50051";
+    RECC_VERBOSE = 1;
+
+    buildPhase = ''
+      runHook preBuild
+
+      cat > hello.c <<'EOF'
+      #include <stdio.h>
+      int main(void) { printf("nixception smoke ok\n"); return 0; }
+      EOF
+
+      echo "compiling hello.c through recc -> nixception ..."
+      # recc runs linking locally, so split compilation in two
+      recc "$CC" -c -O2 -o hello.o hello.c
+      recc "$CC" -o hello hello.o
+
+      test -x hello || { echo "FAIL: recc did not produce an executable"; exit 1; }
+      output="$(./hello)"
+      test "$output" = "nixception smoke ok" \
+        || { echo "FAIL: unexpected program output: $output"; exit 1; }
+      echo "ok: recc-built binary runs and prints the expected line"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/bin"
+      cp hello "$out/bin/"
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Runtime smoke test: one C compile routed through nixceptionHook + recc";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ layus ];
+      platforms = lib.platforms.linux;
+    };
+  };
+in
+makeSetupHook {
+  name = "nixception-hook";
+
+  substitutions = {
+    nixception = "${nixception}";
+    wait4x = "${wait4x}";
+    moreutils = "${moreutils}";
+  };
+
+  passthru.tests = { inherit packaging-check smoke-test; };
+} ./nixception-setup-hook.sh
