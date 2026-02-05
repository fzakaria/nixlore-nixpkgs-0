From: "pacjo" <korycinski.kam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasmazones: init at 1.7.0
Date: Thu, 05 Feb 2026 20:45:30 +0000
Message-ID: <487415.patch.7a8e53457e9f@nixpkgs.nixlore.dev>
In-Reply-To: <487415@nixpkgs.nixlore.dev>
References: <487415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487415/commits/7a8e53457e9ff5d84509311aea291c15afae44c1
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasmazones/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasmazones/package.nix

diff --git a/pkgs/by-name/pl/plasmazones/package.nix b/pkgs/by-name/pl/plasmazones/package.nix
new file mode 100644
index 000000000000..1b8f0a2d9d5e
--- /dev/null
+++ b/pkgs/by-name/pl/plasmazones/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  kdePackages,
+  qt6,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasmazones";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "fuddlesworth";
+    repo = "PlasmaZones";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-fqs11tv8ejRBszWKhNHo1lozI00lsk7aNdOBwqxCG5Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    kdePackages.extra-cmake-modules
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ]
+  ++ (with kdePackages; [
+    kconfig
+    kconfigwidgets
+    kcoreaddons
+    kdbusaddons
+    ki18n
+    kcmutils
+    kwindowsystem
+    kglobalaccel
+    knotifications
+    kcolorscheme
+    layer-shell-qt
+    kwin
+  ]);
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  postInstall = ''
+    substituteInPlace $out/share/systemd/user/plasmazones.service \
+      --replace-fail "/usr/bin/plasmazonesd" "$out/bin/plasmazonesd"
+  '';
+
+  meta = {
+    description = "FancyZones-style window tiling for KDE Plasma";
+    homepage = "https://github.com/fuddlesworth/PlasmaZones";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pacjo ];
+    platforms = lib.platforms.linux;
+  };
+})
