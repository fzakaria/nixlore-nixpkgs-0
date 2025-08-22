From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Fri, 22 Aug 2025 06:51:16 +0000
Message-ID: <435794.patch.78b3de68a94e@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794/commits/78b3de68a94eb7ec43c6cef1d9b1ebceccc02214
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../am/ament-cmake-core-jazzy/package.nix     | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/am/ament-cmake-core-jazzy/package.nix

diff --git a/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix b/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix
new file mode 100644
index 000000000000..7cce6e5e1a7d
--- /dev/null
+++ b/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3Packages,
+  ament-package ? python3Packages.ament-package,
+  catkin-pkg ? python3Packages.catkin-pkg,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament-cmake-core-jazzy";
+  version = "2.5.4-1";
+
+  src = fetchFromGitHub {
+    owner = "ros2-gbp";
+    repo = "ament_cmake-release";
+    tag = "release/jazzy/ament_cmake_core/${finalAttrs.version}";
+    hash = "sha256-e/6Vdq0lu3CHH3PySm6SbSDMa5iK7peJe8i/SA6mE4E=";
+  };
+
+  nativeBuildInputs = [
+    ament-package
+    cmake
+    catkin-pkg
+  ];
+
+  meta = {
+    description = "Core of the ament buildsystem in CMake";
+    homepage = "https://github.com/ros2-gbp/ament_cmake-release/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
