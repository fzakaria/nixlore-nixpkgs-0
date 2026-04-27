From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wayle: init at 0.2.1
Date: Mon, 27 Apr 2026 19:02:55 +0000
Message-ID: <514137.patch.1d60e8a95776@nixpkgs.nixlore.dev>
In-Reply-To: <514137@nixpkgs.nixlore.dev>
References: <514137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514137/commits/1d60e8a957769c8bcccfcb0626cf11e7902331b4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked from 70946dbcfc05c99b6635310282c1c63562dcef54)
---
 pkgs/by-name/wa/wayle/package.nix | 137 ++++++++++++++++++++++++++++++
 1 file changed, 137 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayle/package.nix

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
new file mode 100644
index 000000000000..1bf874e6a902
--- /dev/null
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fftw,
+  glib,
+  gtk4-layer-shell,
+  gtksourceview5,
+  installShellFiles,
+  libpulseaudio,
+  libxkbcommon,
+  makeDesktopItem,
+  nix-update-script,
+  pipewire,
+  pixman,
+  pkg-config,
+  rustPackages_1_94,
+  stdenv,
+  udev,
+  wrapGAppsHook4,
+}:
+let
+  inherit (rustPackages_1_94) rustPlatform;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wayle";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wayle-rs";
+    repo = "wayle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YzDrvCTPuCOCkq0A79IHP+LYZ7ev3IpmWkk6sHuwDts=";
+  };
+
+  cargoHash = "sha256-KYYuB2TsHmHqYDXggWbj6HI0iZ0bepdMVDSQcocfXj4=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    glib
+    installShellFiles
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4-layer-shell.dev
+    gtksourceview5
+    # Not sure why ".dev" is needed here, but CMake doesn't find libxkbcommon otherwise
+    libxkbcommon.dev
+    pixman
+    udev
+
+    # for generating libcava bindings
+    fftw.dev
+    libpulseaudio
+    pipewire.dev
+  ];
+
+  cargoBuildFlags = [
+    "--bin=wayle"
+    "--bin=wayle-settings"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  checkFlags = [
+    # GTK4 failed to initialize (requires GUI?)
+    "--skip=tests::css_loads_into_gtk4"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    cp -r resources/icons "$out/share"
+    cp resources/wayle-settings.svg "$out/share/icons/hicolor/scalable/apps"
+  '';
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      # bash
+      ''
+        installShellCompletion --cmd wayle \
+          --bash <($out/bin/wayle completions bash) \
+          --fish <($out/bin/wayle completions fish) \
+          --zsh <($out/bin/wayle completions zsh)
+      '';
+
+  preFixup = ''
+    # so wayle could access wayle-settings binary
+    gappsWrapperArgs+=( --suffix PATH : $out/bin )
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.wayle.settings.desktop";
+      type = "Application";
+      desktopName = "Wayle Settings";
+      genericName = "Shell Settings";
+      comment = "Configure the Wayle desktop shell";
+      exec = "wayle-settings";
+      icon = "wayle-settings";
+      terminal = false;
+      categories = [
+        "Settings"
+        "DesktopSettings"
+        "GTK"
+      ];
+      keywords = [
+        "wayle"
+        "settings"
+        "shell"
+        "bar"
+        "wayland"
+        "config"
+      ];
+      startupNotify = true;
+      startupWMClass = "com.wayle.settings";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland Elements - A compositor agnostic shell with extensive customization";
+    homepage = "https://github.com/wayle-rs/wayle/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ perchun ];
+    mainProgram = "wayle";
+    platforms = lib.platforms.linux;
+  };
+})
