From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] graphia: move to by-name
Date: Sat, 03 Jan 2026 01:41:56 +0000
Message-ID: <476463.patch.e2b23c29ead8@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/e2b23c29ead8dd7720882d1236042bb9a930f92d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/graphia/default.nix          | 49 -------------------
 pkgs/by-name/gr/graphia/package.nix           | 45 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 45 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/graphia/default.nix
 create mode 100644 pkgs/by-name/gr/graphia/package.nix

diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
deleted file mode 100644
index 9df8a729f035..000000000000
--- a/pkgs/applications/science/misc/graphia/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  lib,
-  cmake,
-  git,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  qtbase,
-  qtdeclarative,
-  qtsvg,
-  qtwebengine,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "graphia";
-  version = "5.2";
-
-  src = fetchFromGitHub {
-    owner = "graphia-app";
-    repo = "graphia";
-    rev = version;
-    sha256 = "sha256-tS5oqpwpqvWGu67s8OuA4uQR3Zb5VzHTY/GnfVQki6k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    git # needs to define some hash as a version
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qtsvg
-    qtwebengine
-  ];
-
-  meta = {
-    # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/graphia.x86_64-darwin
-    broken =
-      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
-    description = "Visualisation tool for the creation and analysis of graphs";
-    homepage = "https://graphia.app";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "Graphia";
-    maintainers = [ lib.maintainers.bgamari ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/gr/graphia/package.nix b/pkgs/by-name/gr/graphia/package.nix
new file mode 100644
index 000000000000..dfe38b62a56e
--- /dev/null
+++ b/pkgs/by-name/gr/graphia/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  git,
+  fetchFromGitHub,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graphia";
+  version = "5.2";
+
+  src = fetchFromGitHub {
+    owner = "graphia-app";
+    repo = "graphia";
+    rev = finalAttrs.version;
+    sha256 = "sha256-tS5oqpwpqvWGu67s8OuA4uQR3Zb5VzHTY/GnfVQki6k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    git # needs to define some hash as a version
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qtwebengine
+  ];
+
+  meta = {
+    # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/graphia.x86_64-darwin
+    broken =
+      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
+    description = "Visualisation tool for the creation and analysis of graphs";
+    homepage = "https://graphia.app";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "Graphia";
+    maintainers = [ lib.maintainers.bgamari ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e17f9171466..3c3a5ebe72ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6637,9 +6637,6 @@ with pkgs;
   ghp-import = with python3Packages; toPythonApplication ghp-import;
 
   ghcid = haskellPackages.ghcid.bin;
-
-  graphia = qt6Packages.callPackage ../applications/science/misc/graphia { };
-
   glfw = glfw3;
 
   glfw3-minecraft = callPackage ../by-name/gl/glfw3/package.nix {
