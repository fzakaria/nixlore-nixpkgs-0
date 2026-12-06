From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] t3code: provide Linux headless browser libraries
Date: Sun, 06 Dec 2026 04:59:45 +0000
Message-ID: <598204.patch.d995a7ebf04d@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204/commits/d995a7ebf04d6c341809b7376685b26b2aabd95d
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed import of both #575675 commits, rebased onto the 0.1.14 tree:
add the Linux LD_LIBRARY_PATH stanza to the wrapper args (with the
comment documenting the downloaded browser requirements), expose
passthru tests (pty + web smoke tests) via tests.nix/web-smoke.py, and
inherit electron in the unwrapped passthru.

web-smoke.py additionally tolerates transient HTTP 503: at v0.1.14 the
server answers 503 on /.well-known/t3/environment while it is still
booting, which made the verbatim test racy.

Fixes #582297.
Supersedes #575675.

Assisted-by: T3 Code (opencode-go/muse-spark-1.3-contributor)
Co-authored-by: Merrkry <merrkry@tsubasa.moe>
---
 pkgs/by-name/t3/t3code/package.nix   | 57 +++++++++++++++++++++---
 pkgs/by-name/t3/t3code/tests.nix     | 45 +++++++++++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix |  1 +
 pkgs/by-name/t3/t3code/web-smoke.py  | 66 ++++++++++++++++++++++++++++
 4 files changed, 164 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/tests.nix
 create mode 100644 pkgs/by-name/t3/t3code/web-smoke.py

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index c625bdf9c022..f64f554e1204 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -4,6 +4,25 @@
   cloudflared,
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
@@ -77,10 +96,38 @@ let
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
+    ]
+    # HTML previews and recording use the downloaded headless browser even in
+    # desktop mode. Its RPATH cannot be patched during the build.
+    # On NixOS, running it currently requires nix-ld or manual ELF patching.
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
@@ -103,12 +150,12 @@ symlinkJoin {
     done
   '';
 
-  passthru = {
+  passthru = t3code-unwrapped.passthru // {
     inherit runtimePackages;
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
-  }
-  // t3code-unwrapped.passthru;
+    tests = callPackage ./tests.nix { t3code = finalAttrs.finalPackage; };
+  };
 
   meta = {
     # Manually inherit so that pos works
@@ -123,4 +170,4 @@ symlinkJoin {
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
index 16937c010f74..87d62aed6721 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -314,6 +314,7 @@ stdenv.mkDerivation (
 
     passthru = {
       inherit captureHelpers;
+      inherit electron;
       updateScript = nix-update-script {
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
diff --git a/pkgs/by-name/t3/t3code/web-smoke.py b/pkgs/by-name/t3/t3code/web-smoke.py
new file mode 100644
index 000000000000..5265e0d2362f
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/web-smoke.py
@@ -0,0 +1,66 @@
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
+        except urllib.error.HTTPError as exc:
+            # The server answers 503 while it is still booting; keep polling.
+            if exc.code != 503:
+                raise
+            if time.monotonic() >= deadline:
+                raise TimeoutError("Server did not become ready within 60 seconds")
+            time.sleep(0.1)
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
