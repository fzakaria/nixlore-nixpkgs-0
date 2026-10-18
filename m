From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t3code: provide Linux headless browser libraries
Date: Sun, 18 Oct 2026 17:29:16 +0000
Message-ID: <575675.patch.589ec08c6b3c@nixpkgs.nixlore.dev>
In-Reply-To: <575675@nixpkgs.nixlore.dev>
References: <575675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575675/commits/589ec08c6b3cc8611b5243b29e29755fc389bae6
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preview browser is downloaded after the build, so its shared libraries
must be available to child processes at runtime.

Add web startup and Electron/node-pty smoke tests to catch packaging
regressions.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/package.nix   | 56 ++++++++++++++++++++++---
 pkgs/by-name/t3/t3code/tests.nix     | 45 ++++++++++++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix |  1 +
 pkgs/by-name/t3/t3code/web-smoke.py  | 61 ++++++++++++++++++++++++++++
 4 files changed, 158 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/tests.nix
 create mode 100644 pkgs/by-name/t3/t3code/web-smoke.py

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index a380fbeee98a..333fc4401b0f 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -3,6 +3,25 @@
   callPackage,
   symlinkJoin,
   makeBinaryWrapper,
+  stdenv,
+  alsa-lib,
+  at-spi2-core,
+  dbus,
+  expat,
+  glib,
+  libgbm,
+  libgcc,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  systemdLibs,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -62,10 +81,37 @@ let
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
+    ]
+    # Both entry points can start the headless browser downloaded at runtime,
+    # whose libraries cannot be patched into its RPATH during the build.
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [
+        alsa-lib
+        at-spi2-core
+        dbus
+        expat
+        glib
+        libgbm
+        libgcc
+        libx11
+        libxcb
+        libxcomposite
+        libxdamage
+        libxext
+        libxfixes
+        libxkbcommon
+        libxrandr
+        nspr
+        nss
+        systemdLibs
+      ])
     ];
 
 in
-symlinkJoin {
+symlinkJoin (finalAttrs: {
   pname = "t3code";
   inherit (t3code-unwrapped) version;
   __structuredAttrs = true;
@@ -81,11 +127,11 @@ symlinkJoin {
     done
   '';
 
-  passthru = {
+  passthru = t3code-unwrapped.passthru // {
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
-  }
-  // t3code-unwrapped.passthru;
+    tests = callPackage ./tests.nix { t3code = finalAttrs.finalPackage; };
+  };
 
   meta = {
     # Manually inherit so that pos works
@@ -100,4 +146,4 @@ symlinkJoin {
       platforms
       ;
   };
-}
+})
diff --git a/pkgs/by-name/t3/t3code/tests.nix b/pkgs/by-name/t3/t3code/tests.nix
new file mode 100644
index 000000000000..c896cca73793
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/tests.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  runCommand,
+  bash,
+  coreutils,
+  python3,
+  t3code,
+}:
+
+{
+  pty = runCommand "t3code-desktop-pty-smoke" { } ''
+    export HOME="$TMPDIR"
+    export T3CODE_HOME="$HOME/.t3"
+    ${coreutils}/bin/timeout 60s env ELECTRON_RUN_AS_NODE=1 \
+      ${lib.getExe t3code.unwrapped.electron} -e '
+        const assert = require("node:assert/strict");
+        const pty = require("${t3code.unwrapped}/libexec/t3code/apps/server/node_modules/node-pty");
+        const deadline = setTimeout(() => { throw new Error("PTY did not exit"); }, 30000);
+        const terminal = pty.spawn("${lib.getExe bash}", [
+          "--noprofile", "--norc", "-c", "printf pty-ok",
+        ], { env: process.env });
+        let output = "";
+        terminal.onData((data) => { output += data; });
+        terminal.onExit(({ exitCode }) => {
+          clearTimeout(deadline);
+          assert.equal(exitCode, 0);
+          assert.equal(output, "pty-ok");
+        });
+      '
+    touch "$out"
+  '';
+
+  web =
+    runCommand "t3code-web-startup-smoke"
+      {
+        T3CODE_TELEMETRY_ENABLED = "false";
+        __darwinAllowLocalNetworking = true;
+      }
+      ''
+        export HOME="$TMPDIR"
+        export T3CODE_HOME="$HOME/.t3"
+        ${python3}/bin/python ${./web-smoke.py} ${t3code}/bin/t3
+        touch "$out"
+      '';
+}
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9eda7a3fe6e1..3fb49d6a34a6 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -223,6 +223,7 @@ stdenv.mkDerivation (
     ];
 
     passthru = {
+      inherit electron;
       updateScript = nix-update-script {
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
diff --git a/pkgs/by-name/t3/t3code/web-smoke.py b/pkgs/by-name/t3/t3code/web-smoke.py
new file mode 100644
index 000000000000..44069fb26e16
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/web-smoke.py
@@ -0,0 +1,61 @@
+import json
+import os
+import socket
+import subprocess
+import sys
+import time
+import urllib.error
+import urllib.request
+
+with socket.socket() as listener:
+    listener.bind(("127.0.0.1", 0))
+    port = listener.getsockname()[1]
+
+base_url = f"http://127.0.0.1:{port}"
+server = subprocess.Popen(
+    [
+        sys.argv[1],
+        "serve",
+        "--mode",
+        "web",
+        "--no-browser",
+        "--host",
+        "127.0.0.1",
+        "--port",
+        str(port),
+        "--base-dir",
+        os.environ["T3CODE_HOME"],
+    ],
+    stdin=subprocess.DEVNULL,
+)
+
+try:
+    deadline = time.monotonic() + 60
+    while True:
+        assert server.poll() is None, f"Server exited with code {server.returncode}"
+        try:
+            with urllib.request.urlopen(
+                f"{base_url}/.well-known/t3/environment", timeout=1
+            ) as response:
+                assert response.status == 200
+                descriptor = json.load(response)
+            break
+        except urllib.error.HTTPError:
+            raise
+        except (urllib.error.URLError, TimeoutError):
+            if time.monotonic() >= deadline:
+                raise TimeoutError("Server did not become ready within 60 seconds")
+            time.sleep(0.1)
+
+    assert descriptor["environmentId"], descriptor
+    with urllib.request.urlopen(base_url, timeout=5) as response:
+        assert response.status == 200
+        assert response.headers.get_content_type() == "text/html"
+        assert response.read().strip(), "Web entry point is empty"
+finally:
+    server.terminate()
+    try:
+        server.wait(timeout=5)
+    except subprocess.TimeoutExpired:
+        server.kill()
+        server.wait()
