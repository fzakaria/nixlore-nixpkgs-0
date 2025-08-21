From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xquartz: modernize; fix --replace instructions
Date: Thu, 21 Aug 2025 03:21:25 +0000
Message-ID: <435466.patch.156d652e2b1d@nixpkgs.nixlore.dev>
In-Reply-To: <435466@nixpkgs.nixlore.dev>
References: <435466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435466/commits/156d652e2b1dc35a42c176acbca14e207b2597a6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xq/xquartz/package.nix | 47 ++++++++++++-----------------
 1 file changed, 20 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 8b60533add34..c0932542cd9f 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -1,23 +1,21 @@
 {
   lib,
   stdenv,
-  buildEnv,
   makeFontsConf,
   gnused,
   writeScript,
   xorg,
-  bashInteractive,
   xterm,
   xcbuild,
   makeWrapper,
   quartz-wm,
   fontconfig,
+  openssl,
   xlsfonts,
   xfontsel,
   ttf_bitstream_vera,
   freefont_ttf,
   liberation_ttf,
-  shell ? "${bashInteractive}/bin/bash",
   unfreeFonts ? false,
   extraFontDirs ? [ ],
 }:
@@ -181,12 +179,13 @@ stdenv.mkDerivation {
     cp ${fontsConf} $fontsConfPath
 
     substituteInPlace $out/bin/startx \
-      --replace "bindir=${xorg.xinit}/bin" "bindir=$out/bin" \
-      --replace 'defaultserver=${xorg.xorgserver}/bin/X' "defaultserver=$out/bin/Xquartz" \
-      --replace "${xorg.xinit}" "$out" \
-      --replace "${xorg.xorgserver}" "$out" \
-      --replace "eval xinit" "eval $out/bin/xinit" \
-      --replace "sysclientrc=/etc/X11/xinit/xinitrc" "sysclientrc=$out/etc/X11/xinit/xinitrc"
+      --replace-fail "${xorg.xinit}" "$out" \
+      --replace-fail "${xorg.xorgserver}" "$out" \
+      --replace-fail 'xinit="xinit"' "xinit=$out/bin/xinit" \
+      --replace-fail 'xauth="xauth"' "xauth=${lib.getExe xorg.xauth}" \
+      --replace-fail 'xterm="xterm"' "xterm=${lib.getExe xterm}" \
+      --replace-fail "sysclientrc=/etc/X11/xinit/xinitrc" "sysclientrc=$out/etc/X11/xinit/xinitrc" \
+      --replace-fail "/usr/bin/openssl" "${lib.getExe openssl}"
 
     wrapProgram $out/bin/Xquartz \
       --set XQUARTZ_APP $out/Applications/XQuartz.app
@@ -195,53 +194,47 @@ stdenv.mkDerivation {
 
     ${xcbuild}/bin/PlistBuddy $out/Applications/XQuartz.app/Contents/Info.plist <<EOF
     Add :LSEnvironment dictionary
-    Add :LSEnvironment:XQUARTZ_DEFAULT_CLIENT string "${xterm}/bin/xterm"
-    Add :LSEnvironment:XQUARTZ_DEFAULT_SHELL string "${shell}"
+    Add :LSEnvironment:XQUARTZ_DEFAULT_CLIENT string "${lib.getExe xterm}"
     Add :LSEnvironment:XQUARTZ_DEFAULT_STARTX string "$defaultStartX"
-    Add :LSEnvironment:FONTCONFIG_FILE string "$fontsConfPath"
     Save
     EOF
 
     substituteInPlace $out/etc/X11/xinit/xinitrc \
-      --replace ${xorg.xinit} $out \
-      --replace xmodmap ${xorg.xmodmap}/bin/xmodmap \
-      --replace xrdb ${xorg.xrdb}/bin/xrdb
+      --replace-fail ${xorg.xinit} $out \
+      --replace-fail xmodmap ${lib.getExe xorg.xmodmap} \
+      --replace-fail xrdb ${lib.getExe xorg.xrdb}
 
     mkdir -p $out/etc/X11/xinit/xinitrc.d
 
     cp ${./10-fontdir.sh} $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh
     substituteInPlace $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh \
       --subst-var-by "SYSTEM_FONTS" "${fonts}/share/X11-fonts/" \
-      --subst-var-by "XSET"         "${xorg.xset}/bin/xset"
+      --subst-var-by "XSET"         "${lib.getExe xorg.xset}"
 
     cp ${./98-user.sh} $out/etc/X11/xinit/xinitrc.d/98-user.sh
 
     cat > $out/etc/X11/xinit/xinitrc.d/99-quartz-wm.sh <<EOF
-    exec ${quartz-wm}/bin/quartz-wm
+    exec ${lib.getExe quartz-wm}
     EOF
     chmod +x $out/etc/X11/xinit/xinitrc.d/99-quartz-wm.sh
 
     substituteInPlace $out/etc/X11/xinit/privileged_startx.d/20-font_cache \
-      --replace ${xorg.xinit} $out
+      --replace-fail ${xorg.xinit} $out
 
     cp ${./font_cache} $out/bin/font_cache
     substituteInPlace $out/bin/font_cache \
       --subst-var-by "shell"           "${stdenv.shell}" \
       --subst-var-by "PATH"            "$out/bin" \
       --subst-var-by "ENCODINGSDIR"    "${xorg.encodings}/share/fonts/X11/encodings" \
-      --subst-var-by "MKFONTDIR"       "${xorg.mkfontdir}/bin/mkfontdir" \
-      --subst-var-by "MKFONTSCALE"     "${xorg.mkfontscale}/bin/mkfontscale" \
+      --subst-var-by "MKFONTDIR"       "${lib.getExe xorg.mkfontdir}" \
+      --subst-var-by "MKFONTSCALE"     "${lib.getExe xorg.mkfontscale}" \
       --subst-var-by "FC_CACHE"        "${fontconfig.bin}/bin/fc-cache" \
       --subst-var-by "FONTCONFIG_FILE" "$fontsConfPath"
   '';
 
-  passthru = {
-    inherit pkgs;
-  };
-
-  meta = with lib; {
-    platforms = platforms.darwin;
+  meta = {
+    platforms = lib.platforms.darwin;
     maintainers = [ ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
