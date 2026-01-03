From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] maskromtool: move to by-name
Date: Sat, 03 Jan 2026 01:41:46 +0000
Message-ID: <476463.patch.695d500a24f7@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/695d500a24f7fc7a8b7d6f0511bceaff6893e5cc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maskromtool/package.nix     | 42 ++++++++++++++++++++
 pkgs/tools/graphics/maskromtool/default.nix | 44 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 42 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ma/maskromtool/package.nix
 delete mode 100644 pkgs/tools/graphics/maskromtool/default.nix

diff --git a/pkgs/by-name/ma/maskromtool/package.nix b/pkgs/by-name/ma/maskromtool/package.nix
new file mode 100644
index 000000000000..fc96dfd5603e
--- /dev/null
+++ b/pkgs/by-name/ma/maskromtool/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "maskromtool";
+  version = "2024-08-18";
+
+  src = fetchFromGitHub {
+    owner = "travisgoodspeed";
+    repo = "maskromtool";
+    rev = "v${version}";
+    hash = "sha256-iuCjAAVEKVwJuAgKITwkXGhKau2DVWhFQLPjp28tjIo=";
+  };
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qttools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "CAD tool for extracting bits from Mask ROM photographs";
+    homepage = "https://github.com/travisgoodspeed/maskromtool";
+    license = [
+      lib.licenses.beerware
+      lib.licenses.gpl1Plus
+    ];
+    maintainers = [
+      lib.maintainers.evanrichter
+    ];
+  };
+}
diff --git a/pkgs/tools/graphics/maskromtool/default.nix b/pkgs/tools/graphics/maskromtool/default.nix
deleted file mode 100644
index 94fbfdb61fe0..000000000000
--- a/pkgs/tools/graphics/maskromtool/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  qt6,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "maskromtool";
-  version = "2024-08-18";
-
-  src = fetchFromGitHub {
-    owner = "travisgoodspeed";
-    repo = "maskromtool";
-    rev = "v${version}";
-    hash = "sha256-iuCjAAVEKVwJuAgKITwkXGhKau2DVWhFQLPjp28tjIo=";
-  };
-
-  buildInputs = [
-    qtbase
-    qt6.qtcharts
-    qt6.qttools
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  meta = {
-    description = "CAD tool for extracting bits from Mask ROM photographs";
-    homepage = "https://github.com/travisgoodspeed/maskromtool";
-    license = [
-      lib.licenses.beerware
-      lib.licenses.gpl1Plus
-    ];
-    maintainers = [
-      lib.maintainers.evanrichter
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 095f16d10bb1..c0ee6da108a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2893,8 +2893,6 @@ with pkgs;
 
   kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
 
-  maskromtool = qt6Packages.callPackage ../tools/graphics/maskromtool { };
-
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
   maubot = with python3Packages; toPythonApplication maubot;
