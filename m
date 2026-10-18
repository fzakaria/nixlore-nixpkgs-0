From: "nguyenphivn" <nguyenphidt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-ngosen: init at 1.6.4
Date: Sun, 18 Oct 2026 14:11:02 +0000
Message-ID: <575620.patch.860768629a02@nixpkgs.nixlore.dev>
In-Reply-To: <575620@nixpkgs.nixlore.dev>
References: <575620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575620/commits/860768629a027d9c0cf144cfc917b3f3a23c2f49
X-GitHub-Login: nguyenphivn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fc/fcitx5-ngosen/package.nix | 112 ++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-ngosen/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-ngosen/package.nix b/pkgs/by-name/fc/fcitx5-ngosen/package.nix
new file mode 100644
index 000000000000..530bd62a8408
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-ngosen/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cargo,
+  cmake,
+  fcitx5,
+  gettext,
+  hicolor-icon-theme,
+  kdePackages,
+  libxcb,
+  librsvg,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3,
+  qt6,
+  rustc,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.dbus-python
+    ps.pyqt6
+    ps.qtpy
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-ngosen";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "ngosen";
+    repo = "ngosen";
+    tag = "ngosen-${finalAttrs.version}-1";
+    hash = "sha256-irCRVN3kiwcvaH424EVU9F5PpJrlKyzTZVDGpEMAMwg=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    cmake
+    gettext
+    kdePackages.extra-cmake-modules
+    librsvg
+    ninja
+    pkg-config
+    pythonEnv
+    qt6.wrapQtAppsHook
+    rustc
+  ];
+
+  buildInputs = [
+    fcitx5
+    kdePackages.extra-cmake-modules
+    pythonEnv
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  dontWrapQtApps = true;
+
+  # The Rust crates are vendored in the source tree and built with --offline.
+  cmakeFlags = [
+    (lib.cmakeBool "NGOSEN_BYTECOMPILE_PYTHON" false)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  # The settings app looks for its translations and the system dictionary under /usr.
+  postPatch = ''
+    substituteInPlace settings-gui/i18n.py \
+      --replace-fail '"/usr/share/locale"' "\"$out/share/locale\""
+    substituteInPlace settings-gui/ui/pages/dict_editor.py \
+      --replace-fail '"/usr/share/fcitx5/ngosen/vietnamese.cm.dict"' \
+                     "\"$out/share/fcitx5/ngosen/vietnamese.cm.dict\""
+  '';
+
+  preConfigure = ''
+    export CARGO_HOME=$TMPDIR/cargo
+  '';
+
+  # The engine dlopens libxcb for XTest and pointer events. Added after fixup, because
+  # patchelf --shrink-rpath would drop it as unused.
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libxcb ]} $out/lib/fcitx5/libngosen.so
+    wrapQtApp $out/bin/fcitx5-ngosen-settings \
+      --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share:$out/share"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=ngosen-(.*)-1" ];
+  };
+
+  meta = {
+    description = "Vietnamese input method engine for Fcitx5";
+    homepage = "https://github.com/ngosen/ngosen";
+    changelog = "https://github.com/ngosen/ngosen/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl21Plus
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ nguyenphivn ];
+    platforms = lib.platforms.linux;
+  };
+})
