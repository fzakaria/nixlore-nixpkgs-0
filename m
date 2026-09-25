From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] codex: package voice support
Date: Fri, 25 Sep 2026 18:52:47 +0000
Message-ID: <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925/commits/90f0ad6eb21ecbacbee4c074d42f067bc54a8d3f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the voice helper on supported platforms and link it against
nixpkgs libopus. Assemble its fixed GStreamer runtime from nixpkgs
libraries and plugins, and test the packaged helper handshake and
runtime initialization.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/co/codex/nix-voice-runtime.patch | 20 ++++
 pkgs/by-name/co/codex/package.nix             | 92 +++++++++++++++++++
 pkgs/by-name/co/codex/test-voice-runtime.nix  | 15 +++
 pkgs/by-name/co/codex/test-voice-runtime.py   | 71 ++++++++++++++
 4 files changed, 198 insertions(+)
 create mode 100644 pkgs/by-name/co/codex/nix-voice-runtime.patch
 create mode 100644 pkgs/by-name/co/codex/test-voice-runtime.nix
 create mode 100644 pkgs/by-name/co/codex/test-voice-runtime.py

diff --git a/pkgs/by-name/co/codex/nix-voice-runtime.patch b/pkgs/by-name/co/codex/nix-voice-runtime.patch
new file mode 100644
index 000000000000..0bed0e9f5295
--- /dev/null
+++ b/pkgs/by-name/co/codex/nix-voice-runtime.patch
@@ -0,0 +1,20 @@
+diff --git a/voice-host/src/runtime.rs b/voice-host/src/runtime.rs
+index 0c795188d452..52b61449cd5e 100644
+--- a/voice-host/src/runtime.rs
++++ b/voice-host/src/runtime.rs
+@@ -127,10 +127,13 @@ impl Runtime {
+
+ fn private_file(root: &Path, relative: &str) -> io::Result<PathBuf> {
+     let path = root.join(relative);
+-    if path.canonicalize()? != path || !path.is_file() {
++    let canonical = path.canonicalize()?;
++    let is_nix_runtime_file = std::env::split_paths("@voiceRuntimeRoots@")
++        .any(|root| canonical.starts_with(&root) && canonical != root);
++    if !path.is_file() || (canonical != path && !is_nix_runtime_file) {
+         return Err(runtime_error());
+     }
+-    Ok(path)
++    Ok(canonical)
+ }
+
+ fn load(path: &Path) -> io::Result<ManuallyDrop<Library>> {
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 701ef009c206..93dbf78b925b 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -5,18 +5,22 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  alsa-lib,
   bubblewrap,
   clang,
   cmake,
   gitMinimal,
+  gst_all_1,
   libcap,
   libclang,
+  libopus,
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
   librusty_v8_src_binding ? callPackage ./librusty_v8_src_binding.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8SrcBinding;
   },
+  linkFarm,
   lld,
   nix-update-script,
   pkg-config,
@@ -29,6 +33,39 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   _experimental-update-script-combinators,
 }:
+let
+  supportsVoice =
+    stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu);
+  voiceRuntimeRoots = [
+    (lib.getLib gst_all_1.gstreamer)
+    (lib.getLib gst_all_1.gst-plugins-base)
+    (lib.getLib gst_all_1.gst-plugins-good)
+  ];
+  # Voice loads a fixed package-relative runtime, ignoring GStreamer discovery.
+  voiceRuntime =
+    let
+      pluginDirectory = if stdenv.hostPlatform.isDarwin then "plugins" else "lib/gstreamer-1.0";
+      pluginSuffix = stdenv.hostPlatform.extensions.sharedLibrary;
+      plugin = package: name: {
+        path = "${lib.getLib package}/lib/gstreamer-1.0/libgst${name}${pluginSuffix}";
+        name = "${pluginDirectory}/libgst${name}${pluginSuffix}";
+      };
+      coreSuffix = if stdenv.hostPlatform.isDarwin then "0.dylib" else "so.0";
+    in
+    linkFarm "codex-voice-runtime" [
+      {
+        path = "${lib.getLib gst_all_1.gstreamer}/lib/libgstreamer-1.0.${coreSuffix}";
+        name = "lib/libgstreamer-1.0.${coreSuffix}";
+      }
+      (plugin gst_all_1.gstreamer "coreelements")
+      (plugin gst_all_1.gst-plugins-base "app")
+      (plugin gst_all_1.gst-plugins-base "audioconvert")
+      (plugin gst_all_1.gst-plugins-base "audioresample")
+      (plugin gst_all_1.gst-plugins-base "opus")
+      (plugin gst_all_1.gst-plugins-good "rtp")
+      (plugin gst_all_1.gst-plugins-good "rtpmanager")
+    ];
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
   version = "0.162.1";
@@ -46,6 +83,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
   cargoHash = "sha256-UTu+ws1DqL375C+1jaVI9HBqDHnTuAQr7/h1rSzsEzg=";
+  # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
+  cargoDeps =
+    (rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      hash = finalAttrs.cargoHash;
+    }).overrideAttrs
+      (previousAttrs: {
+        buildCommand = previousAttrs.buildCommand + ''
+          chmod +w "$out/source-registry-0/opusic-sys-0.7.5/Cargo.toml"
+          substituteInPlace "$out/source-registry-0/opusic-sys-0.7.5/Cargo.toml" \
+            --replace-fail 'default = ["bundled"]' 'default = []'
+        '';
+      });
 
   __structuredAttrs = true;
 
@@ -56,12 +111,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "codex-cli"
     "--package"
     "codex-code-mode-host"
+  ]
+  ++ lib.optionals supportsVoice [
+    "--package"
+    "codex-voice-host"
   ];
   cargoCheckFlags = [
     "--package"
     "codex-cli"
     "--package"
     "codex-code-mode-host"
+  ]
+  ++ lib.optionals supportsVoice [
+    "--package"
+    "codex-voice-host"
   ];
 
   patches = [
@@ -71,8 +134,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
       packageLinkRoots = lib.concatStringsSep ":" (
         [ (toString (lib.getBin ripgrep)) ]
         ++ lib.optionals stdenv.hostPlatform.isLinux [ (toString (lib.getBin bubblewrap)) ]
+        ++ lib.optionals supportsVoice (map toString voiceRuntimeRoots)
       );
     })
+  ]
+  ++ lib.optionals supportsVoice [
+    # Likewise for the voice loader, independently of daemon mode.
+    (replaceVars ./nix-voice-runtime.patch {
+      voiceRuntimeRoots = lib.concatStringsSep ":" (map toString voiceRuntimeRoots);
+    })
+  ]
+  ++ [
     # https://github.com/openai/codex/issues/48195
     ./no-daemon_auto_start.patch
   ];
@@ -97,6 +169,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libclang
     openssl
   ]
+  ++ lib.optionals supportsVoice [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    libopus
+  ]
+  ++ lib.optionals (supportsVoice && stdenv.hostPlatform.isLinux) [
+    alsa-lib
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap
   ];
@@ -120,6 +201,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTY_V8_SRC_BINDING_PATH = librusty_v8_src_binding;
     STABLE_GIT_COMMIT = finalAttrs.buildCommit;
   }
+  // lib.optionalAttrs supportsVoice {
+    OPUS_LIB_DIR = "${lib.getLib libopus}/lib";
+  }
   // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # Link with lld on Darwin. nixpkgs' classic open-source ld64 fails to insert
     # ARM64 branch thunks for this binary, producing `b(l) ARM64 branch out of range`.
@@ -161,6 +245,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -d $out/codex-resources
     ln -s ${lib.getExe bubblewrap} $out/codex-resources/bwrap
   ''
+  + lib.optionalString supportsVoice ''
+    install -d $out/codex-resources/voice/bin
+    mv $out/bin/codex-voice-host $out/codex-resources/voice/bin/
+    cp -a ${voiceRuntime}/. $out/codex-resources/voice/
+  ''
   + lib.optionalString installShellCompletions ''
     installShellCompletion --cmd codex \
       --bash <($out/bin/codex completion bash) \
@@ -185,6 +274,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.tests = {
     app-server-daemon = callPackage ./test-app-server-daemon.nix { codex = finalAttrs.finalPackage; };
+  }
+  // lib.optionalAttrs supportsVoice {
+    voice-runtime = callPackage ./test-voice-runtime.nix { codex = finalAttrs.finalPackage; };
   };
 
   meta = {
diff --git a/pkgs/by-name/co/codex/test-voice-runtime.nix b/pkgs/by-name/co/codex/test-voice-runtime.nix
new file mode 100644
index 000000000000..298ba206dabf
--- /dev/null
+++ b/pkgs/by-name/co/codex/test-voice-runtime.nix
@@ -0,0 +1,15 @@
+{
+  codex,
+  python3,
+  runCommand,
+}:
+runCommand "${codex.name}-voice-runtime-test"
+  {
+    nativeBuildInputs = [ python3 ];
+  }
+  ''
+    python3 ${./test-voice-runtime.py} \
+      ${codex} \
+      ${codex.buildCommit}
+    touch $out
+  ''
diff --git a/pkgs/by-name/co/codex/test-voice-runtime.py b/pkgs/by-name/co/codex/test-voice-runtime.py
new file mode 100644
index 000000000000..e7ff2ad07946
--- /dev/null
+++ b/pkgs/by-name/co/codex/test-voice-runtime.py
@@ -0,0 +1,71 @@
+import json
+import os
+from pathlib import Path
+import select
+import struct
+import subprocess
+import sys
+
+
+package = Path(sys.argv[1])
+build_commit = sys.argv[2]
+
+runtime_environment = {
+    "GST_PLUGIN_PATH": "",
+    "GST_PLUGIN_PATH_1_0": "",
+    "GST_PLUGIN_SYSTEM_PATH": "",
+    "GST_PLUGIN_SYSTEM_PATH_1_0": "",
+    "GST_REGISTRY": "/dev/null",
+    "GST_REGISTRY_UPDATE": "no",
+    "GST_REGISTRY_FORK": "no",
+}
+
+
+def frame(message: dict[str, object]) -> bytes:
+    payload = json.dumps(message, separators=(",", ":")).encode()
+    return struct.pack(">I", len(payload)) + payload
+
+
+def read_exact(stream: subprocess.Popen[bytes], size: int) -> bytes:
+    output = bytearray()
+    assert stream.stdout is not None
+    while len(output) < size:
+        readable, _, _ = select.select([stream.stdout], [], [], 10)
+        if not readable:
+            raise TimeoutError("voice helper response timed out")
+        chunk = os.read(stream.stdout.fileno(), size - len(output))
+        if not chunk:
+            raise EOFError("voice helper exited before replying")
+        output.extend(chunk)
+    return bytes(output)
+
+
+def exchange(stream: subprocess.Popen[bytes], message: dict[str, object]) -> object:
+    assert stream.stdin is not None
+    stream.stdin.write(frame(message))
+    stream.stdin.flush()
+    length = struct.unpack(">I", read_exact(stream, 4))[0]
+    return json.loads(read_exact(stream, length))
+
+
+environment = os.environ.copy()
+environment.update(runtime_environment)
+process = subprocess.Popen(
+    [package / "codex-resources/voice/bin/codex-voice-host"],
+    cwd=package,
+    env=environment,
+    stdin=subprocess.PIPE,
+    stdout=subprocess.PIPE,
+    stderr=subprocess.PIPE,
+    bufsize=0,
+)
+assert exchange(
+    process, {"type": "hello", "protocol": 1, "buildCommit": build_commit}
+) == {"type": "ready"}
+assert exchange(process, {"type": "initializeRuntime"}) == {"type": "runtimeReady"}
+assert exchange(process, {"type": "close"}) == {"type": "closed"}
+assert process.stdin is not None
+assert process.stderr is not None
+process.stdin.close()
+status = process.wait(timeout=10)
+assert status == 0, process.stderr.read().decode(errors="replace")
