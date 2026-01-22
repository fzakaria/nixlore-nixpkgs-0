From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] construo: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:45 +0000
Message-ID: <482587.patch.d9bb201fe4ce@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/d9bb201fe4ced45c405c81547590e7ee83e2c7ac
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/co/construo/package.nix | 46 ++++++++++++++++++++++++++++
 pkgs/games/construo/default.nix      | 42 -------------------------
 pkgs/top-level/all-packages.nix      | 14 +++------
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/co/construo/package.nix
 delete mode 100644 pkgs/games/construo/default.nix

diff --git a/pkgs/by-name/co/construo/package.nix b/pkgs/by-name/co/construo/package.nix
new file mode 100644
index 000000000000..4cbf18d1abf3
--- /dev/null
+++ b/pkgs/by-name/co/construo/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libX11,
+  zlib,
+  xorgproto,
+  withLibGL ? !stdenv.hostPlatform.isDarwin,
+  libGL,
+  withLibGLU ? !stdenv.hostPlatform.isDarwin,
+  libGLU,
+  withLibglut ? !stdenv.hostPlatform.isDarwin,
+  libglut,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "construo";
+  version = "0.2.3";
+
+  src = fetchurl {
+    url = "https://github.com/Construo/construo/releases/download/v${version}/${pname}-${version}.tar.gz";
+    sha256 = "1wmj527hbj1qv44cdsj6ahfjrnrjwg2dp8gdick8nd07vm062qxa";
+  };
+
+  buildInputs = [
+    libX11
+    zlib
+    xorgproto
+  ]
+  ++ lib.optional withLibGL libGL
+  ++ lib.optional withLibGLU libGLU
+  ++ lib.optional withLibglut libglut;
+
+  preConfigure = ''
+    substituteInPlace src/Makefile.in \
+      --replace games bin
+  '';
+
+  meta = {
+    description = "Masses and springs simulation game";
+    mainProgram = "construo.x11";
+    homepage = "http://fs.fsf.org/construo/";
+    license = lib.licenses.gpl3;
+    priority = 10;
+  };
+}
diff --git a/pkgs/games/construo/default.nix b/pkgs/games/construo/default.nix
deleted file mode 100644
index 77c6d9b272f6..000000000000
--- a/pkgs/games/construo/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libX11,
-  zlib,
-  xorgproto,
-  libGL ? null,
-  libGLU ? null,
-  libglut ? null,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "construo";
-  version = "0.2.3";
-
-  src = fetchurl {
-    url = "https://github.com/Construo/construo/releases/download/v${version}/${pname}-${version}.tar.gz";
-    sha256 = "1wmj527hbj1qv44cdsj6ahfjrnrjwg2dp8gdick8nd07vm062qxa";
-  };
-
-  buildInputs = [
-    libX11
-    zlib
-    xorgproto
-  ]
-  ++ lib.optional (libGL != null) libGL
-  ++ lib.optional (libGLU != null) libGLU
-  ++ lib.optional (libglut != null) libglut;
-
-  preConfigure = ''
-    substituteInPlace src/Makefile.in \
-      --replace games bin
-  '';
-
-  meta = {
-    description = "Masses and springs simulation game";
-    mainProgram = "construo.x11";
-    homepage = "http://fs.fsf.org/construo/";
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7016f677632..ea050fde2cde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12193,16 +12193,10 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  construoBase = lowPrio (
-    callPackage ../games/construo {
-      libGL = null;
-      libGLU = null;
-      libglut = null;
-    }
-  );
-
-  construo = construoBase.override {
-    inherit libGL libGLU libglut;
+  construoBase = construo.override {
+    withLibGL = false;
+    withLibGLU = false;
+    withLibglut = false;
   };
 
   crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
