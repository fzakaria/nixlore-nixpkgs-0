From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kvrocks: add test hook
Date: Mon, 20 Apr 2026 06:27:00 +0000
Message-ID: <511657.patch.754c62194602@nixpkgs.nixlore.dev>
In-Reply-To: <511657@nixpkgs.nixlore.dev>
References: <511657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511657/commits/754c621946024136827446d321ce301564b14e75
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvrocks/hook-test.nix | 47 ++++++++++++++++++++++++
 pkgs/by-name/kv/kvrocks/hook.nix      | 15 ++++++++
 pkgs/by-name/kv/kvrocks/hook.sh       | 53 +++++++++++++++++++++++++++
 pkgs/by-name/kv/kvrocks/package.nix   |  8 ++++
 4 files changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/kv/kvrocks/hook-test.nix
 create mode 100644 pkgs/by-name/kv/kvrocks/hook.nix
 create mode 100644 pkgs/by-name/kv/kvrocks/hook.sh

diff --git a/pkgs/by-name/kv/kvrocks/hook-test.nix b/pkgs/by-name/kv/kvrocks/hook-test.nix
new file mode 100644
index 000000000000..8d35aa0648f7
--- /dev/null
+++ b/pkgs/by-name/kv/kvrocks/hook-test.nix
@@ -0,0 +1,47 @@
+{
+  valkey,
+  kvrocks,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "kvrocks-test-hook-test";
+
+  nativeCheckInputs = [
+    valkey
+    kvrocks.hook
+  ];
+
+  dontUnpack = true;
+  doCheck = true;
+
+  preCheck = ''
+    kvrocksTestPort=6380
+    KVROCKS_SOCKET=/tmp/customkvrocks.sock
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    echo "running test"
+    if redis-cli --scan -p $kvrocksTestPort; then
+      echo "connected to kvrocks via localhost"
+      PORT_TEST_RAN=1
+    fi
+
+    if redis-cli --scan -s $KVROCKS_SOCKET; then
+      echo "connected to kvrocks via domain socket"
+      SOCKET_TEST_RAN=1
+    fi
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    [[ $PORT_TEST_RAN == 1 && $SOCKET_TEST_RAN == 1 ]]
+    echo "test passed"
+    touch $out
+  '';
+
+  __darwinAllowLocalNetworking = true;
+}
diff --git a/pkgs/by-name/kv/kvrocks/hook.nix b/pkgs/by-name/kv/kvrocks/hook.nix
new file mode 100644
index 000000000000..ea8034419181
--- /dev/null
+++ b/pkgs/by-name/kv/kvrocks/hook.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  makeSetupHook,
+  kvrocks,
+  valkey,
+}:
+
+makeSetupHook {
+  name = "kvrocks-test-hook";
+
+  substitutions = {
+    cli = lib.getExe' valkey "redis-cli";
+    server = lib.getExe' kvrocks "kvrocks";
+  };
+} ./hook.sh
diff --git a/pkgs/by-name/kv/kvrocks/hook.sh b/pkgs/by-name/kv/kvrocks/hook.sh
new file mode 100644
index 000000000000..48f227dae8f7
--- /dev/null
+++ b/pkgs/by-name/kv/kvrocks/hook.sh
@@ -0,0 +1,53 @@
+# shellcheck shell=bash
+
+preCheckHooks+=('kvrocksStart')
+postCheckHooks+=('kvrocksStop')
+
+kvrocksStart() {
+  if [[ ${kvrocksTestPort:-} == "" ]]; then
+    kvrocksTestPort=6666
+  fi
+
+  mkdir -p "$NIX_BUILD_TOP/run/kvrocks"
+
+  if [[ "${KVROCKS_SOCKET:-}" == "" ]]; then
+    KVROCKS_SOCKET="$NIX_BUILD_TOP/run/kvrocks.sock"
+  fi
+  export KVROCKS_SOCKET
+
+  KVROCKS_CONF="$NIX_BUILD_TOP/run/kvrocks.conf"
+  export KVROCKS_CONF
+
+  cat <<EOF >"$KVROCKS_CONF"
+bind 127.0.0.1 ::1
+unixsocket ${KVROCKS_SOCKET}
+port ${kvrocksTestPort}
+dir $NIX_BUILD_TOP/run/kvrocks
+daemonize no
+EOF
+
+  echo 'starting kvrocks'
+
+  @server@ -c "$KVROCKS_CONF" &
+  KVROCKS_PID=$!
+
+  echo 'waiting for kvrocks to be ready'
+  kvrocks_start_timeout=60
+  kvrocks_start_deadline=$((SECONDS + kvrocks_start_timeout))
+  while ! @cli@ --scan -s "$KVROCKS_SOCKET"; do
+    if ! kill -0 "$KVROCKS_PID" 2>/dev/null; then
+      echo "kvrocks exited before becoming ready"
+      return 1
+    fi
+    if (( SECONDS >= kvrocks_start_deadline )); then
+      echo "timed out after ${kvrocks_start_timeout}s waiting for kvrocks to be ready"
+      return 1
+    fi
+    sleep 1
+  done
+}
+
+kvrocksStop() {
+  echo 'stopping kvrocks'
+  kill "$KVROCKS_PID"
+}
diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index 79da29d3d7b4..b4d28bdd6b63 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -1,4 +1,5 @@
 {
+  callPackage,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -319,6 +320,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    hook = callPackage ./hook.nix { kvrocks = finalAttrs.finalPackage; };
+    tests = {
+      hook = callPackage ./hook-test.nix { kvrocks = finalAttrs.finalPackage; };
+    };
+  };
+
   meta = {
     description = "Distributed key value NoSQL database that uses RocksDB as storage engine and is compatible with Redis protocol";
     homepage = "https://kvrocks.apache.org/";
