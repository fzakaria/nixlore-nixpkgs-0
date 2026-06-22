From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacezero: init at 0.86.01
Date: Mon, 22 Jun 2026 15:39:58 +0000
Message-ID: <534278.patch.6c53b59ed3f3@nixpkgs.nixlore.dev>
In-Reply-To: <534278@nixpkgs.nixlore.dev>
References: <534278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534278/commits/6c53b59ed3f38015ed8f200e360a9b036d6c2a83
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacezero/fix-build.patch | 68 +++++++++++++++++++++++
 pkgs/by-name/sp/spacezero/package.nix     | 64 +++++++++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/sp/spacezero/fix-build.patch
 create mode 100644 pkgs/by-name/sp/spacezero/package.nix

diff --git a/pkgs/by-name/sp/spacezero/fix-build.patch b/pkgs/by-name/sp/spacezero/fix-build.patch
new file mode 100644
index 000000000000..3558e6c642cf
--- /dev/null
+++ b/pkgs/by-name/sp/spacezero/fix-build.patch
@@ -0,0 +1,68 @@
+diff --git a/Makefile b/Makefile
+index 5619dab..28a516c 100755
+--- a/Makefile
++++ b/Makefile
+@@ -1,4 +1,4 @@
+-CC = /usr/bin/gcc 
++CC ?= gcc 
+ #CC=gcc
+ 
+ BINDIR= ./bin
+diff --git a/include/randomnamegen.h b/include/randomnamegen.h
+index 9d54cec..fc4864f 100755
+--- a/include/randomnamegen.h
++++ b/include/randomnamegen.h
+@@ -28,7 +28,6 @@ Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
+ 
+ char *createName(int length);
+ void loadFrequencyTable(char *filename);
+-char *getRandomName();
+ char *getRandomName(int length);
+ char *getRandomFullName();
+ char *getRandomOrkishName();
+diff --git a/include/snow.h b/include/snow.h
+index 1e531ec..bb881a1 100644
+--- a/include/snow.h
++++ b/include/snow.h
+@@ -32,7 +32,7 @@
+ #include "objects.h"
+ 
+ 
+-struct Flake *flakes;
++extern struct Flake *flakes;
+ 
+ struct Flake{
+   float x,y;
+@@ -41,7 +41,6 @@ struct Flake{
+ };
+ 
+ void UpdateFlakes(struct Planet *planet);
+-void DrawFlakes(GdkPixmap *pxmap,GdkGC *pen,int x,int y);
+ void CreateSnow(int h,int w);
+ void DrawFlakes(GdkPixmap *pixmap,GdkGC *pen,int h,int w);
+ 
+diff --git a/src/snow.c b/src/snow.c
+index 0ed9f6b..709fcdb 100644
+--- a/src/snow.c
++++ b/src/snow.c
+@@ -38,6 +38,7 @@
+ 
+ #define NFLAKES 1000
+ 
++struct Flake *flakes;
+ 
+ void CreateSnow(int w,int h){
+   int i;
+diff --git a/src/spacezero.c b/src/spacezero.c
+index 8fa0a7c..02ab6d8 100755
+--- a/src/spacezero.c
++++ b/src/spacezero.c
+@@ -48,7 +48,7 @@
+ #include "planetnames.h"
+ #include "randomnamegen.h"
+ #include "sectors.h"
+-//#include "snow.h"
++#include "snow.h"
+ 
+ 
+ extern int g_objid;  /* id of the objects */
diff --git a/pkgs/by-name/sp/spacezero/package.nix b/pkgs/by-name/sp/spacezero/package.nix
new file mode 100644
index 000000000000..cb4c91bdf6f2
--- /dev/null
+++ b/pkgs/by-name/sp/spacezero/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk2,
+  openal,
+  freealut,
+  libvorbis,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spacezero";
+  version = "0.86.01";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/spacezero/spacezero%20${lib.versions.major finalAttrs.version}.${lib.versions.minor finalAttrs.version}/spacezero-${finalAttrs.version}.tar.gz";
+    hash = "sha256-hYinMFHjXjXm2RI7W+s581dGI8ZOjcTzO05PMAO3MpY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  #Upstream hardcodes /usr/bin/gcc and also has header issues that break
+  #with modern compilers
+  patches = [ ./fix-build.patch ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gtk2
+    openal
+    freealut
+    libvorbis
+    libx11
+  ];
+
+  #Avoids upstream's default "all" target which runs "dirs" and creates
+  # $HOME/.spacezero during build step. We need only bin/ directory.
+  preBuild = ''
+    mkdir -p bin
+  '';
+
+  buildFlags = [
+    "spacezero"
+    "INSTALL_DATA_DIR=$(out)/share/spacezero"
+  ];
+
+  installFlags = [
+    "INSTALL_DIR=$(out)/bin"
+    "INSTALL_DATA_DIR=$(out)/share/spacezero"
+  ];
+
+  meta = {
+    description = "A RTS 2D space combat, single and multiplayer net game";
+    homepage = "https://spacezero.sourceforge.net/";
+    downloadPage = "https://sourceforge.net/projects/spacezero/";
+    mainProgram = "spacezero";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
