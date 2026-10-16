From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readest: 0.12.16 -> 0.12.20, use CEF and fix URI handling
Date: Fri, 16 Oct 2026 15:23:34 +0000
Message-ID: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874/commits/9c5bb14217a172f8ff2100337cb40fcfbec38563
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux backend:
- Select upstream's CEF feature, lockfile and Cargo overrides instead of
  WebKitGTK.
- Use the shared cef-binary distribution, retain its resources and locales,
  and strip its shared libraries.
- Provide X11, PulseAudio, ANGLE and GPU driver library paths, while
  preserving the NVIDIA explicit-sync workaround.
- Check the CEF major version against the selected Cargo lockfile and
  inherit supported platforms from cef-binary.

URI handling:
- Route OAuth callbacks and opened files through the installed desktop
  entry and Nix application wrapper.
- Preserve the desktop URI schemes and provide xdg-open for launching the
  authentication browser.

Build and dependencies:
- Add ALSA and bindgen setup for the updated Linux native audio backend.
- Use pnpm fetcherVersion 5 and regenerate the pnpm dependency hash.
- Remove the redundant standalone Turso JavaScript build, build the
  frontend once before Rust compilation, and disable browser source maps.

Co-authored-by: Fedi Jamoussi <fedi.jamoussi@protonmail.ch>
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/re/readest/package.nix           | 226 +++++++++++-------
 .../readest/use-installed-uri-handlers.patch  |  11 +
 2 files changed, 148 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/re/readest/use-installed-uri-handlers.patch

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 59c331957942..cd1699c9c34d 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -1,159 +1,207 @@
 {
-  stdenv,
-  rustPlatform,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
+  lib,
+  addDriverRunpath,
+  alsa-lib,
+  autoAddDriverRunpath,
+  autoPatchelfHook,
   cargo-tauri,
-  nodejs,
-  pkg-config,
-  webkitgtk_4_1,
-  wrapGAppsHook3,
+  cef-binary,
   fetchFromGitHub,
+  fetchPnpmDeps,
   gtk3,
+  libGL,
+  libpulseaudio,
   librsvg,
-  openssl,
-  glib-networking,
-  autoPatchelfHook,
-  lib,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
   nix-update-script,
-  moreutils,
-  jq,
-  gst_all_1,
+  nodejs,
+  openssl,
+  pkg-config,
+  pnpmConfigHook,
+  pnpm_11,
+  rustPlatform,
+  wrapGAppsHook3,
+  xdg-utils,
+  xz,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.12.16";
+  version = "0.12.20";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XNN66MB13yqHCvnBUgPmdghRnXA7Kz13E0j82EqxocU=";
+    hash = "sha256-7rAQwden1p9zL7gCn54H0mT/XtjmWlwZ2GA9hr4FyRU=";
     fetchSubmodules = true;
   };
 
+  sourceRoot = "${finalAttrs.src.name}/apps/readest-app";
+
+  patches = [
+    # Use the installed desktop entry so URI launches go through the Nix wrapper.
+    ./use-installed-uri-handlers.patch
+  ];
+
   postUnpack = ''
-    # pnpm.configHook has to write to ../.., as our sourceRoot is set to
+    # pnpmConfigHook has to write to ../.., as our sourceRoot is set to
     # apps/readest-app
     chmod -R +w .
-  '';
 
-  sourceRoot = "${finalAttrs.src.name}/apps/readest-app";
+    # Select upstream's CEF lockfile and matching Tauri/Cargo overrides.
+    cp "$sourceRoot/../../Cargo.cef.lock" \
+       "$sourceRoot/../../Cargo.lock"
+
+    cp "$sourceRoot/src-tauri/.cargo/cef.toml" \
+       "$sourceRoot/src-tauri/.cargo/config.toml"
+  '';
 
   pnpmRoot = "../..";
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-LPm50VC7KU1wysxSUxwFZ7pNZutULct05NB5WgjmTws=";
-    pnpmInstallFlags = [
-      # Increase number of fetch attempts to work around timeout issues on slow
-      # networks: "TimeoutError: The operation was aborted due to timeout".
-      #
-      # If this still happens on your network, consider changing some of the
-      # fetch setting and opening a pull request:
-      # https://pnpm.io/settings#request-settings
-      "--fetch-retries=5"
-    ];
+    fetcherVersion = 5;
+    hash = "sha256-sFWLTnf5WHNv2qVNkJbZD2iXSXBH3jvTOEdKLjwK7V4=";
   };
 
   cargoRoot = "../..";
-  cargoHash = "sha256-8wiIf4MFgOUPvljgLN7kbx3H/r57jjiqsxN5P5rZCAA=";
+  cargoHash = "sha256-gG1u9jMtYMEOnmzzWsWdG8otjCdxmX+dthalUYFaNGU=";
 
   buildAndTestSubdir = "src-tauri";
 
+  buildFeatures = [ "cef" ];
+  buildNoDefaultFeatures = true;
+
+  # Skip WebKit/GStreamer setup; preserve the NVIDIA workaround in preFixup.
+  # https://github.com/NixOS/nixpkgs/blob/964f593dcb68c9be87ea8b1b2fd5c093c81a3e1c/pkgs/by-name/ca/cargo-tauri/hook.nix#L39-L48
+  dontTauriFixup = true;
+
   postPatch = ''
+    # Use nixpkgs' CEF distribution instead of the crate's download cache.
+    # The archive metadata check otherwise triggers a separate download.
+    substituteInPlace $cargoDepsCopy/source-registry-*/cef-dll-sys-*/build.rs \
+      --replace-fail \
+        'download_cef::check_archive_json(&package_version, &path.to_string_lossy())?;' \
+        ""
+
+    # The frontend is built explicitly in preBuild.
     substituteInPlace src-tauri/tauri.conf.json \
       --replace-fail \
         '"beforeBuildCommand": "pnpm build && pnpm upload-sourcemaps"' \
-        '"beforeBuildCommand": "pnpm build"' \
+        '"beforeBuildCommand": ""' \
       --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
       --replace-fail '"productName": "Readest"' '"productName": "readest"'
-    jq 'del(.plugins."deep-link")' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+
+    # Do not generate browser source maps; the upstream cleanup step is skipped.
+    substituteInPlace next.config.mjs \
+      --replace-fail \
+        'productionBrowserSourceMaps: exportOutput' \
+        'productionBrowserSourceMaps: false'
+
     substituteInPlace src/services/constants.ts \
       --replace-fail "autoCheckUpdates: true" "autoCheckUpdates: false" \
       --replace-fail "telemetryEnabled: true" "telemetryEnabled: false"
-
-    jq '.version = "${finalAttrs.version}"' package.json | sponge package.json
-
-    mkdir -p src-tauri/plugins/tauri-plugin-turso/dist-js
-    cp -r ${finalAttrs.passthru.tursoPlugin} src-tauri/plugins/tauri-plugin-turso/dist-js
-    jq '.scripts.build = "true"' \
-      src-tauri/plugins/tauri-plugin-turso/package.json | \
-      sponge src-tauri/plugins/tauri-plugin-turso/package.json
   '';
 
   nativeBuildInputs = [
+    autoAddDriverRunpath
+    autoPatchelfHook
     cargo-tauri.hook
     nodejs
+    pkg-config
     pnpmConfigHook
     pnpm_11
-    pkg-config
+    rustPlatform.bindgenHook
     wrapGAppsHook3
-    autoPatchelfHook
-    moreutils
-    jq
   ];
 
   buildInputs = [
-    webkitgtk_4_1
+    alsa-lib
     gtk3
     librsvg
     openssl
-    glib-networking
-    # TTS
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
   ];
 
+  runtimeDependencies = [
+    # Loaded by Winit's X11 backend
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+  ];
+
+  env.CEF_PATH = finalAttrs.passthru.cefPath;
+
   preBuild = ''
-    # set up pdfjs and simplecc
+    # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
+    cefMajor=$(
+      grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
+        sed -nE 's/^version = "([0-9]+)\..*/\1/p'
+    )
+
+    if [ "$cefMajor" != "${lib.versions.major cef-binary.version}" ]; then
+      echo "readest: Cargo.lock wants CEF major '$cefMajor', but cef-binary is ${cef-binary.version}" >&2
+      exit 1
+    fi
+
+    # Set up pdf.js assets.
     pnpm setup-vendors
 
-    # `tauri-plugin-turso` expects frontend files to exist before the build, else it fails with:
-    #
-    # > > tauri-plugin-turso-api@0.1.0 build /build/source/apps/readest-app/src-tauri/plugins/tauri-plugin-turso
-    # > > true
-    # >
-    # >   Error Unable to find your web assets, did you forget to build your web app?
-    #     Your frontendDist is set to "../out" (which is `/build/source/apps/readest-app/out`).
+    # Tauri embeds frontendDist during the Rust build.
     pnpm --filter @readest/readest-app build
   '';
 
-  passthru.updateScript = nix-update-script { };
-
-  passthru.tursoPluginDeps = fetchPnpmDeps {
-    pname = "tauri-plugin-turso";
-    version = finalAttrs.version;
-    src = "${finalAttrs.src}/apps/readest-app/src-tauri/plugins/tauri-plugin-turso";
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-quVUYsT3u4UBhuJ75QQ4SEuW8MhGQ0vGhtwtUj/eKHs=";
-  };
+  postInstall = ''
+    # Pass OAuth callback URLs and opened files to the application.
+    # Remove once cargo-tauri includes https://github.com/tauri-apps/tauri/pull/15929.
+    substituteInPlace "$out/share/applications/readest.desktop" \
+      --replace-fail $'Exec=readest\n' $'Exec=readest %U\n'
+  '';
 
-  passthru.tursoPlugin = stdenv.mkDerivation {
-    pname = "tauri-plugin-turso";
-    version = finalAttrs.version;
-    src = "${finalAttrs.src}/apps/readest-app/src-tauri/plugins/tauri-plugin-turso";
+  preFixup = ''
+    addAutoPatchelfSearchPath --no-recurse ${finalAttrs.passthru.cefPath}
+
+    gappsWrapperArgs+=(
+      # Preserve cargo-tauri.hook's NVIDIA explicit-sync workaround because
+      # dontTauriFixup = true disables the hook's entire fixup script.
+      --set-default __NV_DISABLE_EXPLICIT_SYNC 1
+
+      # The opener plugin uses xdg-open to launch the browser for OAuth.
+      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
+
+      # CEF dlopens PulseAudio; ANGLE needs libGL and GPU drivers.
+      # Provide search paths for loads originating in the separate CEF libraries.
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          addDriverRunpath.driverLink
+          libGL
+          libpulseaudio
+        ]
+      }"
+    )
+  '';
 
-    nativeBuildInputs = [
-      pnpm_11
-      pnpmConfigHook
-      nodejs
-    ];
+  passthru = {
+    cefPath = cef-binary.overrideAttrs {
+      pname = "cef-path";
 
-    pnpmDeps = finalAttrs.passthru.tursoPluginDeps;
+      postInstall = ''
+        find $out -mindepth 1 -delete
+        strip ./Release/*.so*
+        mv ./Release/* $out/
+        mv ./Resources/* $out/
+        mv ./include $out/
 
-    buildPhase = ''
-      pnpm build
-    '';
+        ${xz}/bin/xz -9 -e -c ./CREDITS.html > "$out/CREDITS.html.xz"
+      '';
+    };
 
-    installPhase = ''
-      cp -r dist-js $out
-    '';
+    updateScript = nix-update-script { };
   };
 
   meta = {
@@ -166,6 +214,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       eljamm
       kasifrasi
     ];
-    platforms = lib.platforms.linux;
+    platforms = cef-binary.meta.platforms;
   };
 })
diff --git a/pkgs/by-name/re/readest/use-installed-uri-handlers.patch b/pkgs/by-name/re/readest/use-installed-uri-handlers.patch
new file mode 100644
index 000000000000..6fc188010ba9
--- /dev/null
+++ b/pkgs/by-name/re/readest/use-installed-uri-handlers.patch
@@ -0,0 +1,11 @@
+diff --git a/src-tauri/src/lib.rs b/src-tauri/src/lib.rs
+--- a/src-tauri/src/lib.rs
++++ b/src-tauri/src/lib.rs
+@@ -850,4 +850,6 @@ pub fn run() {
+-            #[cfg(any(target_os = "windows", target_os = "linux"))]
++            // On Linux, use the installed desktop file. Runtime registration
++            // points at the executable directly and bypasses the Nix wrapper.
++            #[cfg(target_os = "windows")]
+             {
+                 use tauri_plugin_deep_link::DeepLinkExt;
+                 let _ = app.deep_link().register_all();
