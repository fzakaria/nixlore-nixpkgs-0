From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fcitx5-m17n: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:55 +0000
Message-ID: <511568.patch.27d4bfe9d9c6@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/27d4bfe9d9c64454eb16152e7a006bc2031b6db7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-m17n/package.nix       | 50 +++++++++++++++++++
 .../tools/inputmethods/fcitx5/fcitx5-m17n.nix | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-m17n/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix

diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
new file mode 100644
index 000000000000..b17bbdc80414
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  fcitx5,
+  m17n_lib,
+  m17n_db,
+  gettext,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-m17n";
+  version = "5.1.6";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-+sQu/P28XV2nkS7rxy+pTXijY1mLvmwbePaJLUtLaBg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    fcitx5
+    m17n_db
+    m17n_lib
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) fcitx5;
+  };
+
+  meta = {
+    description = "m17n support for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-m17n";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ Technical27 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix
deleted file mode 100644
index b17bbdc80414..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-m17n.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  fcitx5,
-  m17n_lib,
-  m17n_db,
-  gettext,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-m17n";
-  version = "5.1.6";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-+sQu/P28XV2nkS7rxy+pTXijY1mLvmwbePaJLUtLaBg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    gettext
-  ];
-
-  buildInputs = [
-    fcitx5
-    m17n_db
-    m17n_lib
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) fcitx5;
-  };
-
-  meta = {
-    description = "m17n support for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-m17n";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Technical27 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e834e09177e5..733a558d486d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2262,8 +2262,6 @@ with pkgs;
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
-  fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
-
   fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix { };
 
   fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
