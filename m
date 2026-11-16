From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redumper-gui: init at 1.2.0
Date: Mon, 16 Nov 2026 02:00:37 +0000
Message-ID: <588848.patch.f604bdb14a00@nixpkgs.nixlore.dev>
In-Reply-To: <588848@nixpkgs.nixlore.dev>
References: <588848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588848/commits/f604bdb14a007044bf45ecb3a49330a3808885dc
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper-gui/package.nix | 124 +++++++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/re/redumper-gui/package.nix

diff --git a/pkgs/by-name/re/redumper-gui/package.nix b/pkgs/by-name/re/redumper-gui/package.nix
new file mode 100644
index 000000000000..5720641bf102
--- /dev/null
+++ b/pkgs/by-name/re/redumper-gui/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyDesktopItems,
+  dbus,
+  desktopToDarwinBundle,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  mpf-check,
+  nix-update-script,
+  noto-fonts-cjk-sans,
+  pkg-config,
+  redumper,
+  rustPlatform,
+  wayland,
+  zenity,
+  zstd,
+  withMpfCheck ? true,
+  # zenity adds ~800 MiB to the closure. Used for flashing firmware/confirmation messages
+  withZenity ? stdenv.hostPlatform.isLinux,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "redumper-gui";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Deterous";
+    repo = "Redumper-GUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s9HPnfuUYcvyWrccq8Z1MZBw2FketnvTeOi0Ltukjfc=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/app/fonts.rs \
+      --replace-fail '"/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc"' \
+        '"${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc"'
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeBinaryWrapper
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  buildInputs = [ zstd ];
+
+  cargoHash = "sha256-r8AvSP2BRTDJL7QbV1JiFdm9n4lcmqa6JC3rAtuhbOU=";
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  # no tests
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm444 assets/icon/icon.png $out/share/icons/hicolor/512x512/apps/redumper-gui.png
+
+    mkdir -p $out/libexec/redumper-gui
+
+    mv $out/bin/redumper-gui $out/libexec/redumper-gui/
+    ln -s ${lib.getExe redumper} $out/libexec/redumper-gui/redumper
+
+    makeBinaryWrapper $out/libexec/redumper-gui/redumper-gui $out/bin/redumper-gui \
+      ${lib.optionalString withMpfCheck "--prefix PATH : ${lib.makeBinPath [ mpf-check ]}"} \
+      ${lib.optionalString withZenity "--prefix PATH : ${lib.makeBinPath [ zenity ]}"}
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        dbus
+        libGL
+        libx11
+        libxcursor
+        libxi
+        libxkbcommon
+        wayland
+      ]
+    } $out/libexec/redumper-gui/redumper-gui
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "redumper-gui";
+      categories = [ "Utility" ];
+      comment = finalAttrs.meta.description;
+      desktopName = "Redumper GUI";
+      exec = "redumper-gui";
+      icon = "redumper-gui";
+      keywords = [
+        "redump"
+        "cd"
+        "dvd"
+        "bluray"
+        "disc"
+        "dump"
+      ];
+      startupWMClass = "Redumper GUI";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GUI for the redumper optical disc dumper";
+    homepage = "https://github.com/Deterous/Redumper-GUI";
+    changelog = "https://github.com/Deterous/Redumper-GUI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "redumper-gui";
+    mainDarwinApp = "Redumper GUI.app";
+  };
+})
