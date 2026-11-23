From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] recomplauncher-unwrapped: init at 0.90.0-beta.68
Date: Mon, 23 Nov 2026 01:03:18 +0000
Message-ID: <591924.patch.be3a9b6b7988@nixpkgs.nixlore.dev>
In-Reply-To: <591924@nixpkgs.nixlore.dev>
References: <591924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591924/commits/be3a9b6b7988f96aedce4bcaf6b11eb57caeaa74
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RecompLauncher finds, installs, updates and starts recompiled and
decompiled PC games. This is the Tauri build of the launcher itself.

- The bundled unrar crate is unfree, so it is made an optional Cargo
  feature. enableUnfree turns it back on, for .rar GameBanana mods.
- SDL comes from nixpkgs instead of the vendored static build.
- The deep link handler registration is skipped: it writes a .desktop
  file pointing at the store path, and the packaged desktop file
  already handles recomplauncher:// links.
- Updates use published GitHub releases only, as upstream moves tags
  until their release is published.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../make-unrar-optional.patch                 |  62 +++++++
 .../re/recomplauncher-unwrapped/package.nix   | 160 ++++++++++++++++++
 .../skip-deep-link-registration.patch         |  13 ++
 .../use-system-sdl3.patch                     |  70 ++++++++
 4 files changed, 305 insertions(+)
 create mode 100644 pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
 create mode 100644 pkgs/by-name/re/recomplauncher-unwrapped/package.nix
 create mode 100644 pkgs/by-name/re/recomplauncher-unwrapped/skip-deep-link-registration.patch
 create mode 100644 pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch b/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
new file mode 100644
index 000000000000..097ba0163201
--- /dev/null
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/make-unrar-optional.patch
@@ -0,0 +1,62 @@
+diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
+index fd59653..fc4bcd6 100644
+--- a/src-tauri/Cargo.toml
++++ b/src-tauri/Cargo.toml
+@@ -37,7 +37,7 @@ sevenz-rust = "0.6"
+ nod = { version = "1.4", default-features = false, features = ["compress-bzip2", "compress-zlib", "compress-zstd"] }
+ chd = "0.4"
+ lz4_flex = { version = "0.11", default-features = false, features = ["std", "safe-decode"] }
+-unrar = "0.5"
++unrar = { version = "0.5", optional = true }
+ flate2 = "1"
+ zstd = "0.13"
+ # .tar.xz releases. Already built in for backhand's xz AppImages; named here since install.rs uses it.
+diff --git a/src-tauri/src/gamebanana.rs b/src-tauri/src/gamebanana.rs
+index b6663ac..04f69d3 100644
+--- a/src-tauri/src/gamebanana.rs
++++ b/src-tauri/src/gamebanana.rs
+@@ -220,7 +220,7 @@ fn kind_of_name(name: &str) -> Option<&'static str> {
+         Some("zip")
+     } else if n.ends_with(".7z") {
+         Some("7z")
+-    } else if n.ends_with(".rar") {
++    } else if cfg!(feature = "unrar") && n.ends_with(".rar") {
+         Some("rar")
+     } else {
+         None
+@@ -237,7 +237,7 @@ pub fn parse_detail(v: &Value) -> Detail {
+             let name = s(f, "_sFile");
+             let av = s(f, "_sAvResult");
+             let why = if kind_of_name(&name).is_none() {
+-                "It isn't a zip, 7z or rar.".to_string()
++                if cfg!(feature = "unrar") { "It isn't a zip, 7z or rar." } else { "It isn't a zip or 7z." }.to_string()
+             } else if av != "clean" {
+                 "GameBanana's virus scan hasn't passed it.".to_string()
+             } else {
+@@ -418,6 +418,10 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
+         }
+         r.map_err(|e| bad(e.to_string()))
+     } else if head.starts_with(b"Rar!\x1A\x07") {
++        #[cfg(not(feature = "unrar"))]
++        return Err(Error::Msg("This build can't open rar files.".into()));
++        #[cfg(feature = "unrar")]
++        {
+         let mut a = unrar::Archive::new(archive).open_for_processing().map_err(|e| bad(e.to_string()))?;
+         let mut count = 0usize;
+         while let Some(h) = a.read_header().map_err(|e| bad(e.to_string()))? {
+@@ -440,6 +444,7 @@ pub fn extract(archive: &Path, to: &Path) -> Result<(), Error> {
+             };
+         }
+         Ok(())
++        }
+     } else {
+         Err(Error::Msg("That download isn't a zip, 7z or rar.".into()))
+     }
+@@ -919,6 +924,7 @@ mod tests {
+         assert_eq!(Ini::parse("\u{feff}[Main]\nA=\"1\"\n").get("Main", "A"), Some("1"));
+     }
+ 
++    #[cfg(feature = "unrar")]
+     #[test]
+     fn unpacks_rar() {
+         // A sample from the unrar crate itself, when it's in the local registry.
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
new file mode 100644
index 000000000000..9eb9eee5a4bb
--- /dev/null
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cargo-tauri,
+  coreutils,
+  glib-networking,
+  gst_all_1,
+  libayatana-appindicator,
+  libsoup_3,
+  lsof,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  pkg-config,
+  rustPlatform,
+  sdl3,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+  zstd,
+  enableUnfree ? false,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "recomplauncher-unwrapped";
+  version = "0.90.0-beta.68";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "elripalda";
+    repo = "RecompLauncher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bTlrD9vQP7ukoLUhee5MY4b8Bqo+6iy8MlbwAE6yCmM=";
+  };
+
+  patches = [
+    # register_all() writes a handler pointing at the store path
+    ./skip-deep-link-registration.patch
+    # UnRAR source is unfree
+    ./make-unrar-optional.patch
+  ];
+
+  # tests call /usr/bin/true and /bin/sleep
+  # tray icon library is loaded with dlopen
+  # ad-hoc signing runs xattr, which isn't in the sandbox
+  postPatch = ''
+    substituteInPlace src-tauri/src/update_rollback_tests.rs \
+      --replace-fail '"/usr/bin/true"' '"${lib.getExe' coreutils "true"}"'
+    substituteInPlace tests/appimage-update.test.cjs \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail 'libayatana-appindicator3.so.1' '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src-tauri/tauri.macos.conf.json \
+      --replace-fail '"signingIdentity": "-"' '"signingIdentity": null'
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    sdl3
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
+    libayatana-appindicator
+    libsoup_3
+    webkitgtk_4_1
+  ];
+
+  cargoHash = "sha256-Aa0FleW/1DQTfclQBO+tLruX6H6r4qCf30Z2L/ABfPs=";
+
+  # gamefiles test runs lsof on macOS
+  nativeCheckInputs = [
+    nodejs
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ lsof ];
+
+  # copies /bin/sleep, a multi-call symlink on Nix
+  # test fixture only has x64 Linux builds
+  # hdiutil isn't in the Darwin sandbox
+  # /etc can't be resolved in the Darwin sandbox
+  checkFlags = [
+    "--skip=tests::a_game_that_hands_off_keeps_counting_while_its_folder_runs"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "--skip=tests::the_badge_check_and_updates_tab_share_one_rule"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=install::mac_archive_tests::a_disk_image_installs_its_app_and_leaves_the_applications_shortcut"
+    "--skip=install::tests::links_that_point_nowhere_are_dropped"
+  ];
+
+  postCheck = ''
+    node --test tests/*.test.cjs
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 src-tauri/icons/icon.png $out/share/icons/hicolor/512x512/apps/recomplauncher.png
+    install -Dm644 src-tauri/icons/icon.svg $out/share/icons/hicolor/scalable/apps/recomplauncher.svg
+  '';
+
+  # notify-rust names notifications after the executable file
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/libexec
+    mv $out/bin/recomplauncher $out/libexec/recomplauncher
+    makeWrapper $out/libexec/recomplauncher $out/bin/recomplauncher "''${gappsWrapperArgs[@]}"
+  '';
+
+  __darwinAllowLocalNetworking = true;
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  buildFeatures = lib.optionals enableUnfree [ "unrar" ];
+  # link nixpkgs sdl3 instead of the vendored static build
+  cargoPatches = [ ./use-system-sdl3.patch ];
+  cargoRoot = "src-tauri";
+  checkType = "debug";
+  dontWrapGApps = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version=unstable"
+    ];
+  };
+
+  meta = {
+    description = "Launcher to find, install, update and play recompiled and decompiled PC games";
+    homepage = "https://recomplauncher.com";
+    changelog = "https://github.com/elripalda/RecompLauncher/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      if enableUnfree then
+        AND [
+          gpl3Plus
+          unfreeRedistributable
+        ]
+      else
+        gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    mainProgram = "recomplauncher";
+  };
+})
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/skip-deep-link-registration.patch b/pkgs/by-name/re/recomplauncher-unwrapped/skip-deep-link-registration.patch
new file mode 100644
index 000000000000..2f0fbd7bdb9b
--- /dev/null
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/skip-deep-link-registration.patch
@@ -0,0 +1,13 @@
+diff --git a/src-tauri/src/lib.rs b/src-tauri/src/lib.rs
+index 67032fc..7db93e3 100644
+--- a/src-tauri/src/lib.rs
++++ b/src-tauri/src/lib.rs
+@@ -10032,7 +10032,7 @@ pub fn run() {
+                 // Windows (a portable copy too) and Linux (an AppImage, the .deb, a build of its
+                 // own) tell the system about the links each time, with the link passed along.
+                 #[cfg(any(windows, target_os = "linux"))]
+-                {
++                if !nix_managed() {
+                     let h = app.handle().clone();
+                     std::thread::spawn(move || {
+                         if let Err(e) = h.deep_link().register_all() {
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
new file mode 100644
index 000000000000..fed3a0efb5ed
--- /dev/null
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
@@ -0,0 +1,70 @@
+diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
+index e76bf41..890e65d 100644
+--- a/src-tauri/Cargo.lock
++++ b/src-tauri/Cargo.lock
+@@ -911,15 +911,6 @@ dependencies = [
+  "error-code",
+ ]
+ 
+-[[package]]
+-name = "cmake"
+-version = "0.1.58"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c0f78a02292a74a88ac736019ab962ece0bc380e3f977bf72e376c5d78ff0678"
+-dependencies = [
+- "cc",
+-]
+-
+ [[package]]
+ name = "color_quant"
+ version = "1.1.0"
+@@ -4954,12 +4945,6 @@ dependencies = [
+  "windows-sys 0.52.0",
+ ]
+ 
+-[[package]]
+-name = "rpkg-config"
+-version = "0.1.2"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5a2d2f3481209a6b42eec2fbb49063fb4e8d35b57023401495d4fe0f85c817f0"
+-
+ [[package]]
+ name = "rust-ini"
+ version = "0.21.3"
+@@ -5136,22 +5121,13 @@ version = "1.2.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
+ 
+-[[package]]
+-name = "sdl3-src"
+-version = "3.4.18"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "400d0fb006a4485fde477cfc56a250c99d7bfb183fefd145c15fe7607db7fc49"
+-
+ [[package]]
+ name = "sdl3-sys"
+ version = "0.7.2+SDL-3.4.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "82b6a7f3cad40c5b318b3539bb4624389f4a03504cd5f4c65030787b962505ac"
+ dependencies = [
+- "cc",
+- "cmake",
+- "rpkg-config",
+- "sdl3-src",
++ "pkg-config",
+ ]
+ 
+ [[package]]
+diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
+index fd59653..b935515 100644
+--- a/src-tauri/Cargo.toml
++++ b/src-tauri/Cargo.toml
+@@ -64,7 +64,7 @@ plist = "1"
+ tauri-plugin-deep-link = "2"
+ # Controllers. SDL 3 is built from source and linked in, with only its joystick and HIDAPI parts:
+ # no SDL library to ship, and nothing needed on the player's system.
+-sdl3-sys = { version = "=0.7.2", default-features = false, features = ["build-from-source-static", "no-default-subsystems", "sdl-joystick", "sdl-hidapi", "sdl-unix-console-build"] }
++sdl3-sys = { version = "=0.7.2", default-features = false, features = ["use-pkg-config"] }
+ 
+ [dev-dependencies]
+ # DwarFS AppImages for appimage.rs's tests (never part of the launcher itself).
