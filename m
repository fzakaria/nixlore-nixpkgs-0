From: "Straying" <dingdang66686@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kylin-virtual-keyboard: init at 4.20.1.0
Date: Mon, 11 Aug 2025 10:07:39 +0000
Message-ID: <432767.patch.7be1fe3ecb2d@nixpkgs.nixlore.dev>
In-Reply-To: <432767@nixpkgs.nixlore.dev>
References: <432767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432767/commits/7be1fe3ecb2d7257bc5cc3c331b1a32b64940bd3
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Kylin Virtual Keyboard, a modern on-screen keyboard developed by OpenKylin.

Features:
- Qt5-based virtual keyboard with Wayland/X11 support
- Fcitx5 integration via D-Bus service
- GLib schema compilation and desktop autostart integration
- Patched install paths for Nix store compatibility

Maintainer: @dingdang66686
License: LGPL-3.0
Homepage: https://gitee.com/openkylin/kylin-virtual-keyboard
---
 maintainers/maintainer-list.nix               |  6 ++
 .../ky/kylin-virtual-keyboard/package.nix     | 73 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ky/kylin-virtual-keyboard/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 92db70b37f4f..04ffba4ffa8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6421,6 +6421,12 @@
     github = "DimitarNestorov";
     githubId = 8790386;
   };
+  dingdang66686 = {
+    name = "Straying";
+    email = "strayingfar@outlook.com";
+    github = "dingdang66686";
+    githubId = 42102822;
+  };
   diniamo = {
     name = "diniamo";
     email = "diniamo53@gmail.com";
diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
new file mode 100644
index 000000000000..170e412dcbdb
--- /dev/null
+++ b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fcitx5,
+  libsForQt5,
+  gsettings-qt,
+  glib,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kylin-virtual-keyboard";
+  version = "4.20.1.0";
+
+  src = fetchFromGitHub {
+    owner = "openkylin";
+    repo = "kylin-virtual-keyboard";
+    rev = "upstream/${version}";
+    sha256 = "sha256-YM5FLJcgjhx7Ks1bgC26Ee4oDF8C6dK8yTtXSnD84aA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qtgraphicaleffects
+    glib
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtdeclarative
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtsvg
+    fcitx5
+    libsForQt5.fcitx5-qt
+    libsForQt5.kwindowsystem
+    gsettings-qt
+  ];
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/etc/xdg/autostart" "${placeholder "out"}/etc/xdg/autostart"
+
+    substituteInPlace data/kylin-virtual-keyboard-xwayland \
+      --replace-fail "/usr" "${placeholder "out"}"
+
+    substituteInPlace data/kylin-virtual-keyboard.desktop \
+      --replace-fail "/usr" "${placeholder "out"}"
+
+    substituteInPlace data/org.fcitx.Fcitx5.VirtualKeyboard.service \
+      --replace-fail "/usr" "${placeholder "out"}"
+  '';
+
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/$pname \
+      --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/$pname-$version"
+  '';
+
+  meta = with lib; {
+    description = "Kylin Virtual Keyboard - a modern on-screen keyboard for Linux";
+    homepage = "https://gitee.com/openkylin/kylin-virtual-keyboard";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ dingdang66686 ];
+    platforms = platforms.linux;
+  };
+}
