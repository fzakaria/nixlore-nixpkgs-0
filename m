From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprqt6engine: init at 0.1.0
Date: Thu, 28 Aug 2025 06:11:16 +0000
Message-ID: <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
In-Reply-To: <437798@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798/commits/d704fc68be072e47646eab7302d3b7262ef4b843
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprqt6engine/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprqt6engine/package.nix

diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
new file mode 100644
index 000000000000..2e4cce33cb43
--- /dev/null
+++ b/pkgs/by-name/hy/hyprqt6engine/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  hyprlang,
+  hyprutils,
+  qt6Packages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprqt6engine";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprqt6engine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WSUMQmfVlpz31o2Tgfue0jnVRCeTrRi3Cy6s2/o8hzQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    hyprlang
+    hyprutils
+    qt6Packages.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = lib.mapAttrsToList lib.cmakeFeature {
+    PLUGINDIR = "${placeholder "out"}/lib/qt-6";
+  };
+
+  meta = {
+    homepage = "https://github.com/hyprwm/hyprqt6engine";
+    description = "Qt6 theme provider for Hyprland";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.kruziikrel13 ];
+    teams = [ lib.teams.hyprland ];
+  };
+})
