From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxdeploy-plugin-qt: init at 0-unstable-2026-03-07
Date: Tue, 14 Apr 2026 15:57:45 +0000
Message-ID: <510008.patch.6f92ccf7b811@nixpkgs.nixlore.dev>
In-Reply-To: <510008@nixpkgs.nixlore.dev>
References: <510008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510008/commits/6f92ccf7b811501db25819e4576f53e69493e333
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/linuxdeploy-plugin-qt/package.nix      | 70 +++++++++++++++++++
 .../linuxdeploy-plugin-qt/wayland-fix.patch   | 11 +++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/li/linuxdeploy-plugin-qt/package.nix
 create mode 100644 pkgs/by-name/li/linuxdeploy-plugin-qt/wayland-fix.patch

diff --git a/pkgs/by-name/li/linuxdeploy-plugin-qt/package.nix b/pkgs/by-name/li/linuxdeploy-plugin-qt/package.nix
new file mode 100644
index 000000000000..7c0e8889b9d2
--- /dev/null
+++ b/pkgs/by-name/li/linuxdeploy-plugin-qt/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  pkg-config,
+  cimg,
+  libjpeg,
+  libpng,
+  nlohmann_json,
+}:
+let
+  excludelist = fetchurl {
+    url = "https://raw.githubusercontent.com/probonopd/AppImages/15a64c20dc23a0154622ba25829364323903b6b5/excludelist";
+    sha256 = "sha256-UNsPiU80sWnEely8DBfbq2Hp7evKW8gmmh5qwb9L2tk=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "linuxdeploy-plugin-qt";
+  version = "0-unstable-2026-03-07";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "linuxdeploy";
+    repo = "linuxdeploy-plugin-qt";
+    rev = "511d51d066f632dfdfbcf0bf7284ec38090812d2";
+    hash = "sha256-q/LL7XVtqCGyMxSFtHK7LinKF/TetYRtAfMpxZzPs6M=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Deploy wayland-graphics-integration-client alongside wayland platform plugin
+    # Without this, wayland EGL rendering fails
+    # https://github.com/linuxdeploy/linuxdeploy-plugin-qt/issues/160
+    ./wayland-fix.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace lib/linuxdeploy/src/core/generate-excludelist.sh \
+      --replace-fail "wget --quiet \"\$url\" -O - " "cat ${excludelist}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    cimg
+    libjpeg
+    libpng
+    nlohmann_json
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+  ];
+
+  meta = {
+    description = "Qt plugin for linuxdeploy to bundle Qt applications into AppImage format";
+    homepage = "https://github.com/linuxdeploy/linuxdeploy-plugin-qt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+    mainProgram = "linuxdeploy-plugin-qt";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/linuxdeploy-plugin-qt/wayland-fix.patch b/pkgs/by-name/li/linuxdeploy-plugin-qt/wayland-fix.patch
new file mode 100644
index 000000000000..5c6a00002a6f
--- /dev/null
+++ b/pkgs/by-name/li/linuxdeploy-plugin-qt/wayland-fix.patch
@@ -0,0 +1,11 @@
+--- a/src/deployers/PlatformPluginsDeployer.cpp
++++ b/src/deployers/PlatformPluginsDeployer.cpp
+@@ -30,7 +30,7 @@ bool PlatformPluginsDeployer::doDeploy() {
+
+             using namespace linuxdeploy::util::misc;
+             if (stringStartsWith(platformToDeploy, "libqwayland")) {
+-                if (!deployStandardQtPlugins({"wayland-decoration-client", "wayland-shell-integration"})) {
++                if (!deployStandardQtPlugins({"wayland-decoration-client", "wayland-graphics-integration-client", "wayland-shell-integration"})) {
+                     return false;
+                 }
+             }
