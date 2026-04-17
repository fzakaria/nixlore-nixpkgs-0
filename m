From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libpkgmanifest: init at 0.5.9
Date: Fri, 17 Apr 2026 10:37:38 +0000
Message-ID: <510848.patch.00533dbc0536@nixpkgs.nixlore.dev>
In-Reply-To: <510848@nixpkgs.nixlore.dev>
References: <510848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510848/commits/00533dbc05365e36dff10d8fc73f8b6fc4f2f744
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/li/libpkgmanifest/package.nix | 50 ++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libpkgmanifest/package.nix

diff --git a/pkgs/by-name/li/libpkgmanifest/package.nix b/pkgs/by-name/li/libpkgmanifest/package.nix
new file mode 100644
index 000000000000..5d81e5fd64b3
--- /dev/null
+++ b/pkgs/by-name/li/libpkgmanifest/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  yaml-cpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpkgmanifest";
+  version = "0.5.9";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = "libpkgmanifest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NWuUu1By7MORITgqac09cOMYrVB91xqiUgxN+7sDPMw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    yaml-cpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_DOCS" false)
+    (lib.cmakeBool "WITH_PYTHON" false)
+    (lib.cmakeBool "WITH_TESTS" false)
+    (lib.cmakeBool "WITH_CODE_COVERAGE" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  meta = {
+    description = "Library for working with RPM manifests";
+    homepage = "https://github.com/rpm-software-management/libpkgmanifest";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "libpkgmanifest";
+    platforms = lib.platforms.all;
+  };
+})
