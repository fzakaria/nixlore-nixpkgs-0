From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-wii-backup-manager: init at 6.0.4
Date: Tue, 26 May 2026 09:48:49 +0000
Message-ID: <524391.patch.cdf72f041d69@nixpkgs.nixlore.dev>
In-Reply-To: <524391@nixpkgs.nixlore.dev>
References: <524391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524391/commits/cdf72f041d694aa07b1ada99a81e7982092ad67c
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/tiny-wii-backup-manager/package.nix    | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
new file mode 100644
index 000000000000..7ad9c8285426
--- /dev/null
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  pkg-config,
+
+  dbus,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  openssl,
+  vulkan-loader,
+  wayland,
+  xdg-utils,
+  zenity,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tiny-wii-backup-manager";
+  version = "6.0.4";
+
+  src = fetchFromGitHub {
+    owner = "mq1";
+    repo = "TinyWiiBackupManager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-utgS0qlrOkZb6BdHPBalOf2Ay2MpIBC6p5FjzVpgQpU=";
+  };
+
+  cargoHash = "sha256-LbJo5a7ZMO0EAhGIhiqcsWR1osE3SNkU3zrrp0y0TR0=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "twbm-gui"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    fontconfig
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    openssl
+    vulkan-loader
+    wayland
+  ];
+
+  # Upstream does not currently ship tests.
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/twbm-gui $out/bin/TinyWiiBackupManager
+
+    install -Dm644 package/linux/AppDir/usr/share/applications/it.mq1.TinyWiiBackupManager.desktop \
+      $out/share/applications/it.mq1.TinyWiiBackupManager.desktop
+    install -Dm644 package/linux/it.mq1.TinyWiiBackupManager.metainfo.xml \
+      $out/share/metainfo/it.mq1.TinyWiiBackupManager.metainfo.xml
+
+    mkdir -p $out/share/icons
+    cp -r package/linux/AppDir/usr/share/icons/hicolor $out/share/icons/
+
+    wrapProgram $out/bin/TinyWiiBackupManager \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          xdg-utils
+          zenity
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          dbus
+          fontconfig
+          libGL
+          libx11
+          libxcb
+          libxcursor
+          libxext
+          libxi
+          libxinerama
+          libxkbcommon
+          libxrandr
+          openssl
+          vulkan-loader
+          wayland
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tiny game backup and homebrew app manager for the Wii";
+    homepage = "https://github.com/mq1/TinyWiiBackupManager";
+    changelog = "https://github.com/mq1/TinyWiiBackupManager/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yisraeldov ];
+    mainProgram = "TinyWiiBackupManager";
+    platforms = lib.platforms.linux;
+  };
+})
