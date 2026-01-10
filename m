From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] xorg.imake: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:25 +0000
Message-ID: <478700.patch.ded93ab2499e@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/ded93ab2499efe38d61155fde5bdc3ba5c0ddc10
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/xorg.section.md        | 2 +-
 pkgs/by-name/nx/nx-libs/package.nix | 3 ++-
 pkgs/by-name/xl/xlife/package.nix   | 3 ++-
 pkgs/servers/x11/xorg/default.nix   | 2 --
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 5 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/doc/packages/xorg.section.md b/doc/packages/xorg.section.md
index 958c5d7fb306..b45ee623fc87 100644
--- a/doc/packages/xorg.section.md
+++ b/doc/packages/xorg.section.md
@@ -16,7 +16,7 @@ cat $(PRINT_PATH=1 nix-prefetch-url $url | tail -n 1) \
 
 ## Individual Tarballs {#individual-tarballs}
 
-The upstream release process for [X11R7.8](https://x.org/wiki/Releases/7.8/) does not include a planned katamari. Instead, each component of X.org is released as its own tarball. We maintain `pkgs/servers/x11/xorg/tarballs.list` as a list of tarballs for each individual package. This list includes X.org core libraries and protocol descriptions, extra newer X11 interface libraries, like `xorg.libxcb`, and classic utilities which are largely unused but still available if needed, like `xorg.imake`.
+The upstream release process for [X11R7.8](https://x.org/wiki/Releases/7.8/) does not include a planned katamari. Instead, each component of X.org is released as its own tarball. We maintain `pkgs/servers/x11/xorg/tarballs.list` as a list of tarballs for each individual package. This list includes X.org core libraries and protocol descriptions, extra newer X11 interface libraries, like `xorg.libxcb`, and classic utilities which are largely unused but still available if needed, like `imake`.
 
 ## Generating Nix Expressions {#generating-nix-expressions}
 
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 04689a184bfe..6a2b37ebb8c6 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -13,6 +13,7 @@
   pkg-config,
   which,
   xorg,
+  imake,
   libtirpc,
 }:
 stdenv.mkDerivation rec {
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     gccmakedep
-    xorg.imake
+    imake
   ];
   buildInputs = [
     libjpeg_turbo
diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index 758a3b618b6a..f14a7270cee1 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -4,6 +4,7 @@
   fetchsvn,
   xorg,
   gccmakedep,
+  imake,
 }:
 
 stdenv.mkDerivation {
@@ -17,7 +18,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    xorg.imake
+    imake
     gccmakedep
   ];
   buildInputs = [ xorg.libX11 ];
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index a65d71d4fcfa..4bcf87f262e5 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -38,7 +38,6 @@
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
-  imake,
   libapplewm,
   libdmx,
   libfontenc,
@@ -205,7 +204,6 @@
 self: with self; {
 
   inherit
-    imake
     libdmx
     libfontenc
     libpciaccess
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 8ae88aaecc26..9430979b82de 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -113,6 +113,7 @@ self: super:
   gccmakedep = lib.warnOnInstantiate "gccmakedep has been removed from xorg namespace, use pkgs.gccmakedep instead" pkgs.gccmakedep; # added 2026-01-10
   iceauth = lib.warnOnInstantiate "iceauth has been removed from xorg namespace, use pkgs.iceauth instead" pkgs.iceauth; # added 2026-01-10
   ico = lib.warnOnInstantiate "ico has been removed from xorg namespace, use pkgs.ico instead" pkgs.ico; # added 2026-01-10
+  imake = lib.warnOnInstantiate "imake has been removed from xorg namespace, use pkgs.imake instead" pkgs.imake; # added 2026-01-10
   luit = lib.warnOnInstantiate "luit has been removed from xorg namespace, use pkgs.luit instead" pkgs.luit; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
