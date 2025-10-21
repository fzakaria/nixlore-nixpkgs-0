From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leela-zero: 0.17 -> 0.17-unstable-2023-02-07, mv to pkgs/by-name
Date: Tue, 21 Oct 2025 01:00:45 +0000
Message-ID: <454043.patch.690fd490fc94@nixpkgs.nixlore.dev>
In-Reply-To: <454043@nixpkgs.nixlore.dev>
References: <454043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454043/commits/690fd490fc94672fa1215470c4fa2175387b51ef
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leela-zero/package.nix | 51 ++++++++++++++++++++++++++
 pkgs/games/leela-zero/default.nix      | 47 ------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 51 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/le/leela-zero/package.nix
 delete mode 100644 pkgs/games/leela-zero/default.nix

diff --git a/pkgs/by-name/le/leela-zero/package.nix b/pkgs/by-name/le/leela-zero/package.nix
new file mode 100644
index 000000000000..7b5440562920
--- /dev/null
+++ b/pkgs/by-name/le/leela-zero/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  libsForQt5,
+  ocl-icd,
+  opencl-headers,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "leela-zero";
+  version = "0.17-unstable-2023-02-07";
+
+  src = fetchFromGitHub {
+    owner = "gcp";
+    repo = "leela-zero";
+    rev = "3ee6d20d0b36ae26120331c610926359cc5837de";
+    hash = "sha256-JF25y471miw/0b7XXBURzK+4WBwZI5ZUP+36/cZUORo=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    boost
+    opencl-headers
+    ocl-icd
+    libsForQt5.qtbase
+    zlib
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Go engine modeled after AlphaGo Zero";
+    homepage = "https://github.com/gcp/leela-zero";
+    license = licenses.gpl3Plus;
+    maintainers = [
+      maintainers.averelld
+      maintainers.omnipotententity
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
deleted file mode 100644
index da7c815fa056..000000000000
--- a/pkgs/games/leela-zero/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  boost,
-  opencl-headers,
-  ocl-icd,
-  qtbase,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "leela-zero";
-  version = "0.17";
-
-  src = fetchFromGitHub {
-    owner = "gcp";
-    repo = "leela-zero";
-    rev = "v${version}";
-    hash = "sha256-AQRp2rkL9KCZdsJN6uz2Y+3kV4lyRLYjWn0p7UOjBMw=";
-    fetchSubmodules = true;
-  };
-
-  buildInputs = [
-    boost
-    opencl-headers
-    ocl-icd
-    qtbase
-    zlib
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "Go engine modeled after AlphaGo Zero";
-    homepage = "https://github.com/gcp/leela-zero";
-    license = licenses.gpl3Plus;
-    maintainers = [
-      maintainers.averelld
-      maintainers.omnipotententity
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77425fcf52c9..9194cee58855 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13380,8 +13380,6 @@ with pkgs;
     pythonSupport = true;
   };
 
-  leela-zero = libsForQt5.callPackage ../games/leela-zero { };
-
   legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
 
   liquidwar = callPackage ../games/liquidwar {
