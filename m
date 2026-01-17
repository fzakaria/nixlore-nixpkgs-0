From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] libcdr: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:33 +0000
Message-ID: <480855.patch.40bd184d6382@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/40bd184d6382e6bc1a41609c03a77e278942bb64
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libcdr/package.nix            | 48 +++++++++++++++++++
 pkgs/development/libraries/libcdr/default.nix | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/li/libcdr/package.nix
 delete mode 100644 pkgs/development/libraries/libcdr/default.nix

diff --git a/pkgs/by-name/li/libcdr/package.nix b/pkgs/by-name/li/libcdr/package.nix
new file mode 100644
index 000000000000..bec87a9a76fa
--- /dev/null
+++ b/pkgs/by-name/li/libcdr/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libwpg,
+  libwpd,
+  lcms2,
+  pkg-config,
+  librevenge,
+  icu,
+  boost,
+  cppunit,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcdr";
+  version = "0.1.8";
+
+  src = fetchurl {
+    url = "https://dev-www.libreoffice.org/src/${pname}-${version}.tar.xz";
+    hash = "sha256-ztZ3yDALKckdMAS7Hd3wuZdhv1VEmRwmwu6PQn6HGTw=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    libwpg
+    libwpd
+    lcms2
+    librevenge
+    icu
+    boost
+    cppunit
+    zlib
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Library providing ability to interpret and import Corel Draw drawings into various applications";
+    homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libcdr";
+    platforms = lib.platforms.all;
+    license = lib.licenses.mpl20;
+  };
+}
diff --git a/pkgs/development/libraries/libcdr/default.nix b/pkgs/development/libraries/libcdr/default.nix
deleted file mode 100644
index eca26ecfd7ea..000000000000
--- a/pkgs/development/libraries/libcdr/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libwpg,
-  libwpd,
-  lcms,
-  pkg-config,
-  librevenge,
-  icu,
-  boost,
-  cppunit,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libcdr";
-  version = "0.1.8";
-
-  src = fetchurl {
-    url = "https://dev-www.libreoffice.org/src/${pname}-${version}.tar.xz";
-    hash = "sha256-ztZ3yDALKckdMAS7Hd3wuZdhv1VEmRwmwu6PQn6HGTw=";
-  };
-
-  strictDeps = true;
-
-  buildInputs = [
-    libwpg
-    libwpd
-    lcms
-    librevenge
-    icu
-    boost
-    cppunit
-    zlib
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Library providing ability to interpret and import Corel Draw drawings into various applications";
-    homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libcdr";
-    platforms = lib.platforms.all;
-    license = lib.licenses.mpl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f8b8a381483..39c8e4986295 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7139,8 +7139,6 @@ with pkgs;
 
   libcec_platform = callPackage ../development/libraries/libcec/platform.nix { };
 
-  libcdr = callPackage ../development/libraries/libcdr { lcms = lcms2; };
-
   libchamplain_libsoup3 = libchamplain.override { withLibsoup3 = true; };
 
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
