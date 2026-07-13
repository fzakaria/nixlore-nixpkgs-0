From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: init at 3.4.0
Date: Mon, 13 Jul 2026 18:01:36 +0000
Message-ID: <541552.patch.33ed2fb2797e@nixpkgs.nixlore.dev>
In-Reply-To: <541552@nixpkgs.nixlore.dev>
References: <541552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541552/commits/33ed2fb2797e07e66edef7b155ec2517c6af0b96
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 121 +++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-lotus/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
new file mode 100644
index 000000000000..64c578ad4f57
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  acl,
+  buildGoModule,
+  cmake,
+  fcitx5,
+  fetchFromGitHub,
+  gettext,
+  go,
+  hicolor-icon-theme,
+  kdePackages,
+  libinput,
+  libx11,
+  nix-update-script,
+  pkg-config,
+  python3,
+  qt6,
+  udev,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      dbus-python
+      pyqt6
+      qtpy
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-lotus";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "LotusInputMethod";
+    repo = "fcitx5-lotus";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-MN83U0/o+vDGCxpYgFxfXAf+Iw59OaXyB7770ppLmEQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    go
+    hicolor-icon-theme
+    kdePackages.extra-cmake-modules
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    acl
+    fcitx5
+    kdePackages.extra-cmake-modules
+    libinput
+    libx11
+    pythonEnv
+    qt6.qtbase
+    udev
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontWrapQtApps = true;
+
+  vendorDir =
+    (buildGoModule {
+      pname = "fcitx5-lotus-go-modules";
+      inherit (finalAttrs) version src;
+      modRoot = "bamboo";
+      vendorHash = "sha256-HjVMGil4bNMTFifxFYtHELdkeKhrumHGrde4msbxvJc=";
+    }).goModules;
+
+  preConfigure = ''
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH=$TMPDIR/go
+
+    rm -rf bamboo/vendor
+    cp -r $vendorDir bamboo/vendor
+  '';
+
+  postPatch = ''
+    substituteInPlace src/lotus-monitor.cpp \
+      --replace-fail 'strcmp(exe_path, "/usr/bin/fcitx5-lotus-server") == 0' \
+                     '(strncmp(exe_path, "/nix/store/", 11) == 0 && strlen(exe_path) >= 24 && strcmp(exe_path + strlen(exe_path) - 24, "/bin/fcitx5-lotus-server") == 0)'
+
+    substituteInPlace server/lotus-server.cpp \
+      --replace-fail 'strcmp(exe_path, "/usr/bin/fcitx5") == 0' \
+                     '(strncmp(exe_path, "/nix/store/", 11) == 0 && strlen(exe_path) >= 11 && strcmp(exe_path + strlen(exe_path) - 11, "/bin/fcitx5") == 0)'
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/lib/udev/rules.d/99-lotus.rules \
+      --replace-fail "/usr/bin/setfacl" "${acl}/bin/setfacl"
+
+    substituteInPlace $out/lib/systemd/system/fcitx5-lotus-server@.service \
+      --replace-fail "/usr/bin/setfacl" "${acl}/bin/setfacl" \
+      --replace-fail "/usr/bin/fcitx5-lotus-server" "$out/bin/fcitx5-lotus-server"
+  '';
+
+  postFixup = ''
+    patchShebangs $out/share/fcitx5-lotus/settings-gui
+    wrapQtApp $out/bin/fcitx5-lotus-settings
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vietnamese input method engine for Fcitx5";
+    homepage = "https://github.com/LotusInputMethod/fcitx5-lotus";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [ imcvampire ];
+    platforms = lib.platforms.linux;
+  };
+})
