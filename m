From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] fcitx5-rime: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:41 +0000
Message-ID: <511403.patch.fd7c5687afa6@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/fd7c5687afa6a6e07559eda49cda1be7a4f80c1f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rime/package.nix       | 65 +++++++++++++++++++
 .../tools/inputmethods/fcitx5/fcitx5-rime.nix | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-rime/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix

diff --git a/pkgs/by-name/fc/fcitx5-rime/package.nix b/pkgs/by-name/fc/fcitx5-rime/package.nix
new file mode 100644
index 000000000000..3ab643daf337
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-rime/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  zstd,
+  fcitx5,
+  librime,
+  rime-data,
+  symlinkJoin,
+  rimeDataPkgs ? [ rime-data ],
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-rime";
+  version = "5.1.13";
+
+  src = fetchurl {
+    url = "https://download.fcitx-im.org/fcitx5/${pname}/${pname}-${version}.tar.zst";
+    hash = "sha256-KB4IOLq6mRB1ZnOPg4Avpk6vp29xbLkDGYXvCdtrjA8=";
+  };
+
+  cmakeFlags = [
+    "-DRIME_DATA_DIR=${placeholder "out"}/share/rime-data"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    gettext
+    zstd
+  ];
+
+  buildInputs = [
+    fcitx5
+    librime
+  ];
+
+  rimeDataDrv = symlinkJoin {
+    name = "fcitx5-rime-data";
+    paths = rimeDataPkgs;
+    postBuild = ''
+      mkdir -p $out/share/rime-data
+
+      # Ensure default.yaml exists
+      [ -e "$out/share/rime-data/default.yaml" ] || touch "$out/share/rime-data/default.yaml"
+    '';
+  };
+
+  postInstall = ''
+    cp -r "${rimeDataDrv}/share/rime-data/." $out/share/rime-data/
+  '';
+
+  meta = {
+    description = "RIME support for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-rime";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
deleted file mode 100644
index 3ab643daf337..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  cmake,
-  extra-cmake-modules,
-  gettext,
-  zstd,
-  fcitx5,
-  librime,
-  rime-data,
-  symlinkJoin,
-  rimeDataPkgs ? [ rime-data ],
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-rime";
-  version = "5.1.13";
-
-  src = fetchurl {
-    url = "https://download.fcitx-im.org/fcitx5/${pname}/${pname}-${version}.tar.zst";
-    hash = "sha256-KB4IOLq6mRB1ZnOPg4Avpk6vp29xbLkDGYXvCdtrjA8=";
-  };
-
-  cmakeFlags = [
-    "-DRIME_DATA_DIR=${placeholder "out"}/share/rime-data"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    gettext
-    zstd
-  ];
-
-  buildInputs = [
-    fcitx5
-    librime
-  ];
-
-  rimeDataDrv = symlinkJoin {
-    name = "fcitx5-rime-data";
-    paths = rimeDataPkgs;
-    postBuild = ''
-      mkdir -p $out/share/rime-data
-
-      # Ensure default.yaml exists
-      [ -e "$out/share/rime-data/default.yaml" ] || touch "$out/share/rime-data/default.yaml"
-    '';
-  };
-
-  postInstall = ''
-    cp -r "${rimeDataDrv}/share/rime-data/." $out/share/rime-data/
-  '';
-
-  meta = {
-    description = "RIME support for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-rime";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ae015a7f4b1..3603d280bb74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
-
   fcitx5-table-extra = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-extra.nix { };
 
   fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
