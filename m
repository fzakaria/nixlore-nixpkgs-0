From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] fcitx5-rime: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:58 +0000
Message-ID: <511568.patch.521c011ed7f5@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/521c011ed7f56d9d29afd6c1436eefc158c79f16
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
index a1c3484588c1..0b1b1fe23c6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2262,8 +2262,6 @@ with pkgs;
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
-  fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
-
   fcitx5-table-extra = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-extra.nix { };
 
   fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
