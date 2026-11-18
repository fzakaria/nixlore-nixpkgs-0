From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-lumo: init at 0.5.11
Date: Wed, 18 Nov 2026 13:18:25 +0000
Message-ID: <589916.patch.776163352708@nixpkgs.nixlore.dev>
In-Reply-To: <589916@nixpkgs.nixlore.dev>
References: <589916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589916/commits/776163352708619fa4f2b7494d324b9a195bb4db
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/proton-lumo.nix                   |  80 +++++++++++
 .../pr/proton-lumo/disable-updater.patch      |  51 +++++++
 pkgs/by-name/pr/proton-lumo/package.nix       | 130 ++++++++++++++++++
 pkgs/by-name/pr/proton-lumo/update.sh         |  28 ++++
 5 files changed, 290 insertions(+)
 create mode 100644 nixos/tests/proton-lumo.nix
 create mode 100644 pkgs/by-name/pr/proton-lumo/disable-updater.patch
 create mode 100644 pkgs/by-name/pr/proton-lumo/package.nix
 create mode 100755 pkgs/by-name/pr/proton-lumo/update.sh

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 37b49ba22820..0e5a44fcfa43 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1563,6 +1563,7 @@ in
   };
   prosody = runTest ./xmpp/prosody.nix;
   prosody-mysql = handleTest ./xmpp/prosody-mysql.nix { };
+  proton-lumo = runTest ./proton-lumo.nix;
   prowlarr = runTest ./prowlarr.nix;
   proxy = runTest ./proxy.nix;
   pt2-clone = runTest ./pt2-clone.nix;
diff --git a/nixos/tests/proton-lumo.nix b/nixos/tests/proton-lumo.nix
new file mode 100644
index 000000000000..65ba44b57a72
--- /dev/null
+++ b/nixos/tests/proton-lumo.nix
@@ -0,0 +1,80 @@
+{ lib, pkgs, ... }:
+let
+  settings = (pkgs.formats.json { }).generate "settings.json" {
+    search_shortcut = "Ctrl+L";
+    launch_at_startup = true;
+  };
+in
+{
+  name = "proton-lumo";
+  meta.maintainers = with lib.maintainers; [ WitteShadovv ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      test-support.displayManager.auto.user = "alice";
+      # Lets the test driver inspect alice's display
+      environment.variables.XAUTHORITY = "${config.users.users.alice.home}/.Xauthority";
+
+      environment.systemPackages = [
+        pkgs.proton-lumo
+        pkgs.xdg-utils
+        # Logs every connection, so an update check is noticed before any TLS
+        (pkgs.writers.writePython3Bin "connection-logger" { } ''
+          import socket
+          import sys
+
+          server = socket.create_server(("127.0.0.1", int(sys.argv[1])))
+          print("listening", flush=True)
+          while True:
+              conn, _ = server.accept()
+              print("connection", flush=True)
+              conn.close()
+        '')
+      ];
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("Lumo starts and loads the production web app"):
+        # Stand-in update server that the disabled in-app updater must never contact.
+        # wait_for_open_port would connect to it, so wait for its own message instead.
+        machine.succeed("connection-logger 8443 >/tmp/update-checks.log 2>&1 &")
+        machine.wait_until_succeeds("grep -q listening /tmp/update-checks.log")
+        machine.succeed(
+            "su - alice -c 'install -D -m 644 ${settings} ~/.config/me.proton.lumo-app/settings.json'"
+        )
+        # https, because release builds refuse plain http update servers without connecting
+        machine.succeed(
+            "su - alice -c 'DISPLAY=:0 LUMO_UPDATE_MANIFEST_URL=https://127.0.0.1:8443/latest.json lumo-desktop >&2 &'"
+        )
+        # The startup update check runs before the window is shown
+        machine.wait_for_window("Lumo: Your Private AI Assistant")
+        # The VM is offline, so WebKit reports that it cannot resolve the host
+        machine.wait_for_text("lumo.proton.me")
+        machine.screenshot("proton-lumo")
+
+    with subtest("The in-app updater never checks for updates"):
+        machine.fail("grep connection /tmp/update-checks.log")
+        # Connections are logged, so the check above is meaningful
+        machine.execute("curl -s -m 5 https://127.0.0.1:8443/")
+        machine.wait_until_succeeds("grep -q connection /tmp/update-checks.log")
+
+    with subtest("Launch at startup runs the wrapper from PATH"):
+        machine.wait_for_file("/home/alice/.config/autostart/lumo.desktop")
+        machine.succeed("grep -qE '^Exec=lumo-desktop *$' /home/alice/.config/autostart/lumo.desktop")
+
+    with subtest("Lumo handles the sign-in callback scheme"):
+        machine.succeed(
+            "su - alice -c 'xdg-mime query default x-scheme-handler/proton-lumo' | grep -Fx lumo.desktop"
+        )
+  '';
+}
diff --git a/pkgs/by-name/pr/proton-lumo/disable-updater.patch b/pkgs/by-name/pr/proton-lumo/disable-updater.patch
new file mode 100644
index 000000000000..e1d829a409bf
--- /dev/null
+++ b/pkgs/by-name/pr/proton-lumo/disable-updater.patch
@@ -0,0 +1,51 @@
+diff --git a/src-tauri/src/tray.rs b/src-tauri/src/tray.rs
+index 4b944b3..77a7f22 100644
+--- a/src-tauri/src/tray.rs
++++ b/src-tauri/src/tray.rs
+@@ -43,13 +43,6 @@ pub fn sync_icon_for_theme(app: &AppHandle) {
+ pub fn create(app: &AppHandle) -> tauri::Result<()> {
+     let show_item = MenuItem::with_id(app, "show", "Show App", true, None::<&str>)?;
+     let settings_item = MenuItem::with_id(app, "settings", "Settings", true, Some("CmdOrCtrl+,"))?;
+-    let update_item = MenuItem::with_id(
+-        app,
+-        "check-updates",
+-        "Check for Updates",
+-        true,
+-        None::<&str>,
+-    )?;
+     let about_item = MenuItem::with_id(app, "about", "About Lumo", true, None::<&str>)?;
+     let quit_item = MenuItem::with_id(app, "quit", "Quit", true, Some("CmdOrCtrl+Q"))?;
+ 
+@@ -63,7 +56,6 @@ pub fn create(app: &AppHandle) -> tauri::Result<()> {
+         true,
+         &[
+             &about_item,
+-            &update_item,
+             &PredefinedMenuItem::separator(app)?,
+             &settings_item,
+             &show_item,
+@@ -96,7 +88,6 @@ pub fn create(app: &AppHandle) -> tauri::Result<()> {
+         &[
+             &show_item,
+             &settings_item,
+-            &update_item,
+             &about_item,
+             &quit_item,
+         ],
+diff --git a/src-tauri/src/updater.rs b/src-tauri/src/updater.rs
+index 426e065..7b0d26f 100644
+--- a/src-tauri/src/updater.rs
++++ b/src-tauri/src/updater.rs
+@@ -60,7 +60,12 @@ fn mandatory(current: &Version, release: &Version, raw: &serde_json::Value) -> b
+     *current < minimum
+ }
+ 
++// Every update check goes through here. Updates are delivered through Nix, so
++// report that none are available.
++#[allow(unreachable_code, unused_variables)]
+ async fn check(app: &AppHandle) -> Result<Option<(Update, bool)>, String> {
++    return Ok(None);
++
+     let mut builder = app.updater_builder().timeout(Duration::from_secs(15));
+ 
+     if let Some(url) = manifest_url() {
diff --git a/pkgs/by-name/pr/proton-lumo/package.nix b/pkgs/by-name/pr/proton-lumo/package.nix
new file mode 100644
index 000000000000..fdb873ae2ac7
--- /dev/null
+++ b/pkgs/by-name/pr/proton-lumo/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wrapGAppsHook3,
+  aws-lc,
+  dbus,
+  glib-networking,
+  gst_all_1,
+  libayatana-appindicator,
+  webkitgtk_4_1,
+  xdg-utils,
+  cacert,
+  procps,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "proton-lumo";
+  version = "0.5.11";
+
+  src = fetchFromGitHub {
+    owner = "ProtonLumo";
+    repo = "lumo-desktop";
+    # Upstream does not push tags; this is the merge commit of the release branch.
+    rev = "8009991dd07446206fbd65e101406c4b9d1a22b7";
+    hash = "sha256-hDtRhM712sTNyReJXSZRFOc92Zhzn6bn6H+JQG1hSFk=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-81DOyNG/8AneUSW+1xbudlnITLCWvVejvOvEBPCLi1c=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-7rG2tsf8McHaytY2Kj78UpCH7G+GuIw3ouTBWKbmj4U=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Updates are delivered through Nix, not the in-app updater
+    ./disable-updater.patch
+  ];
+
+  postPatch = ''
+    # disable-updater.patch only covers update checks made through updater.rs
+    if grep -rn --include='*.rs' --exclude=updater.rs \
+      -e updater_builder -e UpdaterExt -e '\.updater()' src-tauri/src; then
+      echo "Found an update check outside updater.rs; extend disable-updater.patch" >&2
+      exit 1
+    fi
+
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+    # The autostart entry would otherwise point at the unwrapped binary in this store path
+    substituteInPlace $cargoDepsCopy/*/tauri-plugin-autostart-*/src/lib.rs \
+      --replace-fail "builder.set_app_path(&current_exe.display().to_string());" \
+                     'builder.set_app_path("${finalAttrs.meta.mainProgram}");'
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    aws-lc
+    dbus
+    glib-networking
+    libayatana-appindicator
+    webkitgtk_4_1
+    # Microphone capture for dictation
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
+
+  # Upstream defaults to Proton's internal development environment. This origin
+  # is also the only remote page granted IPC and microphone access.
+  env.LUMO_URL = "https://lumo.proton.me";
+
+  postInstall = ''
+    # The bundler files the 256px icon in the directory for 512px HiDPI icons
+    mv $out/share/icons/hicolor/256x256{@2,}
+    install -Dm644 src-tauri/icons/icon.png $out/share/icons/hicolor/512x512/apps/lumo-desktop.png
+  '';
+
+  # Sign-in happens in the default browser
+  preFixup = ''
+    gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ xdg-utils ]})
+  '';
+
+  nativeCheckInputs = [
+    # reqwest refuses to build a client without CA certificates
+    cacert
+    # The bash connector tests call ps
+    procps
+  ];
+
+  # Upstream runs its test suite in the dev profile; the release profile would
+  # link every test binary with fat LTO
+  checkType = "debug";
+  checkFeatures = [ "test-utils" ];
+
+  passthru = {
+    tests = { inherit (nixosTests) proton-lumo; };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Desktop app for Lumo, Proton's AI assistant";
+    homepage = "https://proton.me/lumo";
+    changelog = "https://github.com/ProtonLumo/lumo-desktop/blob/${finalAttrs.src.rev}/changelog.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ WitteShadovv ];
+    mainProgram = "lumo-desktop";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/pr/proton-lumo/update.sh b/pkgs/by-name/pr/proton-lumo/update.sh
new file mode 100755
index 000000000000..ef8ee7c33742
--- /dev/null
+++ b/pkgs/by-name/pr/proton-lumo/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p common-updater-scripts coreutils curl git jq nix-update
+# shellcheck shell=bash
+set -euo pipefail
+
+# Upstream publishes each release as a commit on the default branch without
+# pushing a tag, so the version is read from package.json at that commit.
+
+attr=${UPDATE_NIX_ATTR_PATH:-proton-lumo}
+repo=ProtonLumo/lumo-desktop
+
+rev=$(git ls-remote "https://github.com/$repo.git" HEAD | cut -f1)
+version=$(curl --fail --silent --show-error \
+  "https://raw.githubusercontent.com/$repo/$rev/package.json" | jq -r .version)
+old_version=${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --eval --json -A "$attr.version" | jq -r .)}
+
+if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+  echo "unexpected upstream version '$version'" >&2
+  exit 1
+fi
+
+if [[ $(printf '%s\n' "$old_version" "$version" | sort -V | tail -n1) == "$old_version" ]]; then
+  echo "$attr is already at $old_version (upstream: $version)"
+  exit 0
+fi
+
+update-source-version "$attr" "$version" --rev="$rev"
+nix-update "$attr" --version=skip --no-src
