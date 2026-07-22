From: =?utf-8?q?Laurent_St=C3=A9phenne?= <laurent@guibi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvfs: init at 0.1.0
Date: Wed, 22 Jul 2026 21:21:53 +0000
Message-ID: <544691.patch.9c2b03c4d8e2@nixpkgs.nixlore.dev>
In-Reply-To: <544691@nixpkgs.nixlore.dev>
References: <544691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544691/commits/9c2b03c4d8e259e894a07b9cb8453829179e3d23
X-GitHub-Login: Guibi-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/op/openvfs/package.nix

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
new file mode 100644
index 000000000000..3d980dc83048
--- /dev/null
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fuse3,
+  kdePackages,
+  nix-update-script,
+  nlohmann_json,
+  qt6,
+}:
+#
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openvfs";
+  version = "0.1.0-unstable-2026-07-22";
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "openvfs";
+    rev = "525d8c6c9158c12604b0aaaedb6bae532804328d";
+    hash = "sha256-O/or88niQACm7oA9MGqHZe+cw9XTAzUKhfkBg3fGUz8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    qt6.qtbase
+    fuse3
+  ];
+
+  buildInputs = [
+    fuse3
+    nlohmann_json
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ECM_DIR" "${kdePackages.extra-cmake-modules}/share/ECM/cmake")
+    (lib.cmakeBool "KDE_INSTALL_USE_QT_SYS_PATHS" false)
+    (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt6.qtbase}")
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Virtual Filesystem Layer for cloud storages for the free desktop (FUSE based files-on-demand)";
+    homepage = "https://github.com/opencloud-eu/openvfs";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "openvfs";
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
