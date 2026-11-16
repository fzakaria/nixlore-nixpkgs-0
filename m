From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] t3code: fix native speech library loading on Linux
Date: Mon, 16 Nov 2026 19:10:37 +0000
Message-ID: <589125.patch.860726597a83@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/860726597a83fb2b095c2f60933eee66d6212fd4
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 52 +++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index a3fa867c5781..3c9d31b1eb27 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,4 +1,5 @@
 {
+  autoPatchelfHook,
   cctools,
   copyDesktopItems,
   electron_44,
@@ -16,6 +17,7 @@
   pkg-config,
   python3,
   stdenv,
+  vulkan-loader,
   writeDarwinBundle,
   xcbuild,
   fetchPnpmDeps,
@@ -67,6 +69,7 @@ stdenv.mkDerivation (
       cacert
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
       copyDesktopItems
       pkg-config
     ]
@@ -77,7 +80,11 @@ stdenv.mkDerivation (
       xcbuild
     ];
 
-    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      libsecret
+      stdenv.cc.cc.lib
+      vulkan-loader
+    ];
 
     pnpmWorkspaces = [
       # `...` suffix is used to also include other workspace packages that are
@@ -132,15 +139,15 @@ stdenv.mkDerivation (
       pnpm vp cache clean
     '';
 
-    # Many dependencies vendors many prebuilt native artifacts for non-host
-    # platforms, and some of those binaries are statically linked. Let fixup
-    # handle wrappers, shebangs, and stripping, but skip patchelf on the
-    # vendored tree.
+    # The pnpm tree includes static, musl, and foreign-platform binaries.
+    # Generic RPATH fixups cannot inspect some of these static prebuilds.
     dontPatchELF = true;
-    # The tmpdir audit hook also shells out to patchelf while scanning every
-    # vendored ELF for leaked build paths. That produces spurious warnings on
-    # some dependencies' static foreign-platform binaries.
+    # The tmpdir audit also runs patchelf on every ELF, causing spurious errors.
     noAuditTmpdir = true;
+    # Patch only host modules in postFixup, avoiding unrelated musl dependencies.
+    dontAutoPatchelf = true;
+    # Speech backends load sibling libraries relative to their own directory.
+    autoPatchelfFlags = [ "--preserve-origin" ];
 
     installPhase = ''
       runHook preInstall
@@ -208,10 +215,31 @@ stdenv.mkDerivation (
     '';
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${nodeArch}/pty.node; do
-        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
-      done
+      modules="$out/libexec/t3code/node_modules/.pnpm"
+      koffi=( "$modules"/@koromix+koffi-linux-${nodeArch}@*/node_modules/@koromix/koffi-linux-${nodeArch}/linux_${nodeArch}/koffi.node )
+
+      # Load Vulkan with Koffi so Read Aloud's downloaded plugin can find it.
+      patchelf --add-needed libvulkan.so.1 "''${koffi[@]}"
+      autoPatchelf \
+        "$modules"/node-pty@*/node_modules/node-pty/prebuilds/linux-${nodeArch} \
+        "''${koffi[@]}" \
+        "$modules"/@transcribe-cpp+linux-${nodeArch}-cpu-vulkan@*/node_modules/@transcribe-cpp/linux-${nodeArch}-cpu-vulkan
+    '';
+
+    doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      # The standalone Node CLI can mask missing C++ runtime dependencies;
+      # exercise local dictation with the same runtime as the desktop worker.
+      ELECTRON_RUN_AS_NODE=1 ${lib.getExe electron} --input-type=module -e '
+        const speech = await import(process.argv[1]);
+        if (!speech.getAvailableBackends().some(backend => backend.kind === "cpu")) {
+          throw new Error("Native speech CPU backend is unavailable");
+        }
+      ' "$out/libexec/t3code/apps/server/node_modules/transcribe-cpp/dist/index.js"
+
+      runHook postInstallCheck
     '';
 
     desktopItems = [
