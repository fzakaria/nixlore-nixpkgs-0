From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] fcitx5-bamboo: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:52 +0000
Message-ID: <511568.patch.620d650bb9fc@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/620d650bb9fc3fa69e4bef91099b8248dbf9723e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-bamboo/package.nix     | 48 +++++++++++++++++++
 .../inputmethods/fcitx5/fcitx5-bamboo.nix     | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-bamboo/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix

diff --git a/pkgs/by-name/fc/fcitx5-bamboo/package.nix b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
new file mode 100644
index 000000000000..2b75181a719b
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  fcitx5,
+  gettext,
+  go,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-bamboo";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = "fcitx5-bamboo";
+    rev = finalAttrs.version;
+    hash = "sha256-BaN/KrKIC3roNq4mkWfq8uq0w+G+ehrl/jEl0DJ6RC0=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gettext
+    go
+  ];
+
+  buildInputs = [
+    fcitx5
+  ];
+
+  preConfigure = ''
+    export GOCACHE=$TMPDIR/go-cache
+  '';
+
+  meta = {
+    description = "Vietnamese input method engine support for Fcitx";
+    homepage = "https://github.com/fcitx/fcitx5-bamboo";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
deleted file mode 100644
index 2b75181a719b..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  fcitx5,
-  gettext,
-  go,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fcitx5-bamboo";
-  version = "1.0.10";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = "fcitx5-bamboo";
-    rev = finalAttrs.version;
-    hash = "sha256-BaN/KrKIC3roNq4mkWfq8uq0w+G+ehrl/jEl0DJ6RC0=";
-    fetchSubmodules = true;
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gettext
-    go
-  ];
-
-  buildInputs = [
-    fcitx5
-  ];
-
-  preConfigure = ''
-    export GOCACHE=$TMPDIR/go-cache
-  '';
-
-  meta = {
-    description = "Vietnamese input method engine support for Fcitx";
-    homepage = "https://github.com/fcitx/fcitx5-bamboo";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e2b8b98b493..7b3cade77eb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-bamboo = callPackage ../tools/inputmethods/fcitx5/fcitx5-bamboo.nix { };
-
   fcitx5-skk = qt6Packages.callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { };
 
   fcitx5-anthy = callPackage ../tools/inputmethods/fcitx5/fcitx5-anthy.nix { };
