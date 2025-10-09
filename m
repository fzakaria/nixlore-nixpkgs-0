From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garden-of-coloured-lights: move to by-name, modernize
Date: Thu, 09 Oct 2025 20:05:55 +0000
Message-ID: <450423.patch.d8cf88b06b6c@nixpkgs.nixlore.dev>
In-Reply-To: <450423@nixpkgs.nixlore.dev>
References: <450423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450423/commits/d8cf88b06b6c9b1484bf16e2b13075ebe997e7ff
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ga/garden-of-coloured-lights/package.nix  | 47 +++++++++++++++++++
 .../garden-of-coloured-lights/default.nix     | 44 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ga/garden-of-coloured-lights/package.nix
 delete mode 100644 pkgs/games/garden-of-coloured-lights/default.nix

diff --git a/pkgs/by-name/ga/garden-of-coloured-lights/package.nix b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
new file mode 100644
index 000000000000..4ad230655160
--- /dev/null
+++ b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  allegro4,
+}:
+
+let
+  allegro = allegro4;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "garden-of-coloured-lights";
+  version = "1.0.9";
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+  buildInputs = [ allegro ];
+
+  prePatch = ''
+    noInline='s/inline //'
+    sed -e "$noInline" -i src/stuff.c
+    sed -e "$noInline" -i src/stuff.h
+  '';
+
+  src = fetchurl {
+    url = "mirror://sourceforge/garden/${finalAttrs.version}/garden-${finalAttrs.version}.tar.gz";
+    hash = "sha256-2vhzLCKaTMBPRgUUv/G6BRcfqtqeGVdccqUKkU8jUuM=";
+  };
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: main.o:src/main.c:58: multiple definition of
+  #     `eclass'; eclass.o:src/eclass.c:21: first defined here
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  meta = {
+    description = "Old-school vertical shoot-em-up / bullet hell";
+    mainProgram = "garden";
+    homepage = "https://sourceforge.net/projects/garden/";
+    maintainers = [ ];
+    license = lib.licenses.gpl3;
+  };
+})
diff --git a/pkgs/games/garden-of-coloured-lights/default.nix b/pkgs/games/garden-of-coloured-lights/default.nix
deleted file mode 100644
index 77e252633532..000000000000
--- a/pkgs/games/garden-of-coloured-lights/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  allegro,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "garden-of-coloured-lights";
-  version = "1.0.9";
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [ allegro ];
-
-  prePatch = ''
-    noInline='s/inline //'
-    sed -e "$noInline" -i src/stuff.c
-    sed -e "$noInline" -i src/stuff.h
-  '';
-
-  src = fetchurl {
-    url = "mirror://sourceforge/garden/${version}/garden-${version}.tar.gz";
-    sha256 = "1qsj4d7r22m5f9f5f6cyvam1y5q5pbqvy5058r7w0k4s48n77y6s";
-  };
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: main.o:src/main.c:58: multiple definition of
-  #     `eclass'; eclass.o:src/eclass.c:21: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  meta = with lib; {
-    description = "Old-school vertical shoot-em-up / bullet hell";
-    mainProgram = "garden";
-    homepage = "https://sourceforge.net/projects/garden/";
-    maintainers = [ ];
-    license = licenses.gpl3;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..04dc7a3f3e41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13451,8 +13451,6 @@ with pkgs;
 
   freeciv_gtk = freeciv;
 
-  garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
-
   gl-gsync-demo = callPackage ../games/gl-gsync-demo {
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
