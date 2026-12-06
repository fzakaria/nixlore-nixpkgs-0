From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] t3code: 0.1.8 -> 0.1.14
Date: Sun, 06 Dec 2026 04:59:41 +0000
Message-ID: <598204.patch.0450dcf475d7@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204/commits/0450dcf475d7f9a95db226aa0387ee4d05085f7a
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pingdotgg/t3code/releases/tag/v0.1.14

- Drop the vite.config.ts host substitution: upstream already defaults
  to 127.0.0.1 since v0.1.14, so --replace-fail hard-errored.
- Carry over the pending #589125 changes, verified against the v0.1.14
  source: KDE/Hyprland window-capture helpers,
  T3CODE_DESKTOP_LAUNCHER_PATH wrappers, resource-monitor GNU date fix,
  autoPatchelf for node-pty/koffi/transcribe-cpp, speech CPU-backend
  install check, and the desktop entry fixes. This supersedes #589125.

Assisted-by: T3 Code (opencode-go/muse-spark-1.3-contributor)
Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/t3/t3code/capture-helper.nix   |  47 ++++++++
 pkgs/by-name/t3/t3code/package.nix          |  11 +-
 pkgs/by-name/t3/t3code/resource-monitor.nix |  15 ++-
 pkgs/by-name/t3/t3code/unwrapped.nix        | 115 ++++++++++++++++----
 4 files changed, 165 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/capture-helper.nix

diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix
new file mode 100644
index 000000000000..8d4c105a2352
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/capture-helper.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  wayland,
+  dbus,
+  backend,
+  src,
+  version,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "t3code-${backend}-snap-shot";
+  inherit src version;
+
+  sourceRoot = "${src.name}/native/${backend}-snap-shot";
+  cargoHash =
+    {
+      kde = "sha256-ZbetrRAvnNLLS51IwR9xLb1NhnpFQB4J1ahn4CthJy0=";
+      hyprland = "sha256-oki1DAzUJ/8YIFhaJlw2wOukiQMcAaexdJqxDcFXFW4=";
+    }
+    .${backend};
+
+  nativeBuildInputs = lib.optionals (backend == "hyprland") [ pkg-config ];
+  buildInputs = lib.optionals (backend == "hyprland") [ wayland ];
+  nativeCheckInputs = lib.optionals (backend == "kde") [ dbus ];
+
+  postPatch = lib.optionalString (backend == "kde") ''
+    # The tests start a private bus; /etc/dbus-1 is absent in the sandbox.
+    substituteInPlace src/transport_tests.rs \
+      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
+
+  postInstall = lib.optionalString (backend == "hyprland") ''
+    # The protocol XML files contain the notices required for redistribution.
+    mkdir -p "$out/share/t3code/hyprland-capture"
+    cp -r protocols "$out/share/t3code/hyprland-capture/"
+  '';
+
+  meta = {
+    description = "Native ${backend} window capture helper for T3 Code";
+    homepage = "https://github.com/pingdotgg/t3code";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "t3-${backend}-snap-shot";
+  };
+}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..5e798b615ed5 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -90,9 +90,16 @@ symlinkJoin {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+  postBuild = ''
     for program in "$out/bin"/*; do
-      wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
+      if [[ "$(basename "$program")" == t3code-desktop ]]; then
+        wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs} \
+          --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
+      ${lib.optionalString (wrapperArgs != [ ]) ''
+        else
+          wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
+      ''}
+      fi
     done
   '';
 
diff --git a/pkgs/by-name/t3/t3code/resource-monitor.nix b/pkgs/by-name/t3/t3code/resource-monitor.nix
index 021f6c2fb97a..e0e2abb3e988 100644
--- a/pkgs/by-name/t3/t3code/resource-monitor.nix
+++ b/pkgs/by-name/t3/t3code/resource-monitor.nix
@@ -1,5 +1,8 @@
 {
+  lib,
+  ps,
   rustPlatform,
+  stdenv,
   t3code-unwrapped,
 }:
 
@@ -9,7 +12,17 @@ rustPlatform.buildRustPackage {
 
   sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
 
-  cargoHash = "sha256-5cmG2daM1bVOA23gjjoalbx0fEL1hmqV6WZov0sUZp8=";
+  cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ ps ];
+
+  postPatch = ''
+    # Convert BSD date syntax to GNU date syntax.
+    substituteInPlace src/main.rs \
+      --replace-fail '"-r",' '"-d",' \
+      --replace-fail '&(row.start_time_micros / 1_000_000).to_string(),' \
+                     '&format!("@{}", row.start_time_micros / 1_000_000),'
+  '';
 
   meta = {
     description = "Native resource diagnostics sidecar for T3 Code";
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2c083c7fbc8f..31a63162d401 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,4 +1,6 @@
 {
+  autoPatchelfHook,
+  callPackage,
   cctools,
   copyDesktopItems,
   electron_44,
@@ -17,6 +19,7 @@
   python3,
   spdx-license-list-data,
   stdenv,
+  vulkan-loader,
   writeDarwinBundle,
   xcbuild,
   fetchPnpmDeps,
@@ -34,6 +37,13 @@ stdenv.mkDerivation (
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
     pnpm = pnpm_12;
+    captureHelpers = lib.genAttrs [ "kde" "hyprland" ] (
+      backend:
+      callPackage ./capture-helper.nix {
+        inherit backend;
+        inherit (finalAttrs) src version;
+      }
+    );
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
         "assets/prod/black-macos-1024.png"
@@ -43,7 +53,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "t3code-unwrapped";
-    version = "0.1.8";
+    version = "0.1.14";
     strictDeps = true;
     __structuredAttrs = true;
 
@@ -51,14 +61,12 @@ stdenv.mkDerivation (
       owner = "pingdotgg";
       repo = "t3code";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-QPZpT/1zm5sLIDw3AOzUCIrmOFPwUU8jP/q1A8GzLow=";
+      hash = "sha256-sR8dtnMN4GgSDIxpHf184n5LmclPPLGXsw+twSI/IlE=";
     };
 
     postPatch = ''
-      substituteInPlace apps/web/vite.config.ts \
-        --replace-fail 'const host = explicitHost || "localhost";' \
-                       'const host = explicitHost || "127.0.0.1";'
-
+      # Upstream already defaults the web dev server host to 127.0.0.1 since
+      # v0.1.14 (apps/web/vite.config.ts), so no substitution is needed here.
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
       cp ${spdx-license-list-data.json}/json/details/*.json \
         .generated/third-party-licenses/spdx/v3.28.0
@@ -77,6 +85,7 @@ stdenv.mkDerivation (
       cacert
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
       copyDesktopItems
       pkg-config
     ]
@@ -87,7 +96,11 @@ stdenv.mkDerivation (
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
@@ -109,7 +122,7 @@ stdenv.mkDerivation (
         ;
 
       fetcherVersion = 5;
-      hash = "sha256-ir2iMNpT5nA4ieTZT/7v5tawKH137DcfGFuzgxHfJjY=";
+      hash = "sha256-OOWOuXgI5fEcdAF+SjJnJW5waKB9vMxHHYk1JtesL1o=";
     };
 
     preBuild = ''
@@ -124,6 +137,10 @@ stdenv.mkDerivation (
       # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
       # `vp config` needs git
       pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
+
+      # pnpmConfigHook only patches root node_modules. Workspace shims must also
+      # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
+      patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
     '';
 
     pnpmBuildScript = "build:desktop";
@@ -132,15 +149,15 @@ stdenv.mkDerivation (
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
@@ -166,6 +183,20 @@ stdenv.mkDerivation (
       install -Dm755 \
         native/browser-secret/build/${stdenv.hostPlatform.node.arch}/t3-browser-secret \
         "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
+
+      # Shared Electron uses the unpackaged resource paths in DesktopSnapShot.
+      while IFS= read -r file; do
+        install -Dm444 "apps/desktop/gnome-extension/$file" \
+          "$out/libexec/t3code/apps/desktop/gnome-extension/$file"
+      done < <(jq -r '.files[]' apps/desktop/gnome-extension/bundle.json)
+
+      # The setup code rejects symlinks, including for bundled helpers.
+      install -Dm755 ${lib.getExe captureHelpers.kde} \
+        "$out/libexec/t3code/native/kde-snap-shot/target/release/t3-kde-snap-shot"
+      install -Dm755 ${lib.getExe captureHelpers.hyprland} \
+        "$out/libexec/t3code/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot"
+      cp -r ${captureHelpers.hyprland}/share/t3code/hyprland-capture/protocols \
+        "$out/libexec/t3code/native/hyprland-snap-shot/"
     ''
     + ''
 
@@ -176,9 +207,15 @@ stdenv.mkDerivation (
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
+        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Match upstream's single-architecture bundle exclusions, including objc-js.
+      find "$out/libexec/t3code" -type d \
+        -path '*/prebuilds/darwin-${if stdenv.hostPlatform.isAarch64 then "x64" else "arm64"}' \
+        -prune -exec rm -rf {} +
+
       # node-pty tries to chmod this helper at runtime, but the Nix store is
       # immutable by then.
       find "$out"/libexec/t3code \
@@ -194,6 +231,24 @@ stdenv.mkDerivation (
       # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
       ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
         "$out" "${appName}" t3code-desktop t3code
+
+      # Import upstream's usage descriptions without running its packaging CLI.
+      pnpm --dir scripts exec node --input-type=module - \
+        "$out/Applications/${appName}.app/Contents/Info.plist" <<'EOF'
+      import { readFileSync, writeFileSync } from "node:fs";
+      import { Effect, Path } from "effect";
+      import plist from "plist";
+      import { createBuildConfig } from "./build-desktop-artifact.ts";
+
+      const config = createBuildConfig("mac", "dir", "${finalAttrs.version}", false, false);
+      const { mac } = await Effect.runPromise(Effect.provide(config, Path.layer));
+      const file = process.argv[2];
+      const info = plist.parse(readFileSync(file, "utf8"));
+      for (const [key, value] of Object.entries(mac.extendInfo)) {
+        if (/^NS.*UsageDescription$/.test(key)) info[key] = value;
+      }
+      writeFileSync(file, plist.build(info));
+      EOF
     ''
     + ''
       mkdir --parents \
@@ -213,10 +268,28 @@ stdenv.mkDerivation (
     '';
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
-        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
-      done
+      # Resolve libstdc++ and Vulkan through buildInputs, retaining $ORIGIN for
+      # the speech library's sibling ggml libraries.
+      autoPatchelf \
+        "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch} \
+        "$out"/libexec/t3code/node_modules/.pnpm/@koromix+koffi-linux-${stdenv.hostPlatform.node.arch}@*/node_modules/@koromix/koffi-linux-${stdenv.hostPlatform.node.arch}/linux_${stdenv.hostPlatform.node.arch} \
+        "$out"/libexec/t3code/node_modules/.pnpm/@transcribe-cpp+linux-${stdenv.hostPlatform.node.arch}-cpu-vulkan@*/node_modules/@transcribe-cpp/linux-${stdenv.hostPlatform.node.arch}-cpu-vulkan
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
@@ -227,12 +300,14 @@ stdenv.mkDerivation (
         exec = "t3code-desktop %U";
         terminal = false;
         icon = "t3code";
-        startupWMClass = "t3code";
+        startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
       })
     ];
 
     passthru = {
+      inherit captureHelpers;
       updateScript = nix-update-script {
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
