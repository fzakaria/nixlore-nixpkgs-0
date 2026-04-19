From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] fcitx5-anthy: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:35 +0000
Message-ID: <511403.patch.f7b128124724@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/f7b12812472406335f40025c6b41df3c25afe09e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-anthy/package.nix      | 42 +++++++++++++++++++
 .../inputmethods/fcitx5/fcitx5-anthy.nix      | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-anthy/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix

diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
new file mode 100644
index 000000000000..dbf8ad0a078f
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  fcitx5,
+  anthy,
+  gettext,
+  zstd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-anthy";
+  version = "5.1.10";
+
+  src = fetchurl {
+    url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
+    hash = "sha256-t4ZdPAPvUbd2iQvfUlFlpUTjC+RG4nYuDFPIfpBZB4Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gettext # msgfmt
+    pkg-config
+    zstd
+  ];
+  buildInputs = [
+    fcitx5
+    anthy
+  ];
+
+  meta = {
+    description = "Anthy Wrapper for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-anthy";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ elnudev ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
deleted file mode 100644
index dbf8ad0a078f..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  fcitx5,
-  anthy,
-  gettext,
-  zstd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-anthy";
-  version = "5.1.10";
-
-  src = fetchurl {
-    url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
-    hash = "sha256-t4ZdPAPvUbd2iQvfUlFlpUTjC+RG4nYuDFPIfpBZB4Y=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gettext # msgfmt
-    pkg-config
-    zstd
-  ];
-  buildInputs = [
-    fcitx5
-    anthy
-  ];
-
-  meta = {
-    description = "Anthy Wrapper for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-anthy";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ elnudev ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5e3b1dd807b..aa5b640b7dab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-anthy = callPackage ../tools/inputmethods/fcitx5/fcitx5-anthy.nix { };
-
   fcitx5-chewing = callPackage ../tools/inputmethods/fcitx5/fcitx5-chewing.nix { };
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
