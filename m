From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] xorg.libfontenc: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:27 +0000
Message-ID: <478700.patch.d72a13229b08@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/d72a13229b0848098634c159a1e680ae35ab1228
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix     | 2 --
 pkgs/servers/x11/xorg/overrides.nix   | 1 +
 pkgs/tools/admin/turbovnc/default.nix | 3 ++-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index bcda63523e3c..2a7ccf6f5bab 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -39,7 +39,6 @@
   font-winitzki-cyrillic,
   font-xfree86-type1,
   libapplewm,
-  libfontenc,
   libfs,
   libice,
   libpciaccess,
@@ -203,7 +202,6 @@
 self: with self; {
 
   inherit
-    libfontenc
     libpciaccess
     libxcb
     libxcvt
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b9cb1cb514b3..62f754fd97be 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -115,6 +115,7 @@ self: super:
   ico = lib.warnOnInstantiate "ico has been removed from xorg namespace, use pkgs.ico instead" pkgs.ico; # added 2026-01-10
   imake = lib.warnOnInstantiate "imake has been removed from xorg namespace, use pkgs.imake instead" pkgs.imake; # added 2026-01-10
   libdmx = lib.warnOnInstantiate "libdmx has been removed from xorg namespace, use pkgs.libdmx instead" pkgs.libdmx; # added 2026-01-10
+  libfontenc = lib.warnOnInstantiate "libfontenc has been removed from xorg namespace, use pkgs.libfontenc instead" pkgs.libfontenc; # added 2026-01-10
   luit = lib.warnOnInstantiate "luit has been removed from xorg namespace, use pkgs.luit instead" pkgs.luit; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index b12bec21ab26..49993890e47e 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libfontenc,
   xterm,
 }:
 
@@ -94,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "Xfont2" X11_Xfont2_LIB' 'set(X11_Xfont2_LIB ${xorg.libXfont2}/lib/libXfont2.so)  #'
-    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "fontenc" X11_Fontenc_LIB' 'set(X11_Fontenc_LIB ${xorg.libfontenc}/lib/libfontenc.so)  #'
+    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "fontenc" X11_Fontenc_LIB' 'set(X11_Fontenc_LIB ${libfontenc}/lib/libfontenc.so)  #'
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "pixman-1" X11_Pixman_LIB' 'set(X11_Pixman_LIB ${xorg.pixman}/lib/libpixman-1.so)  #'
   '';
 
