From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tigervnc: unbreak the darwin build
Date: Tue, 07 Jul 2026 13:04:57 +0000
Message-ID: <539264.patch.769423c000ef@nixpkgs.nixlore.dev>
In-Reply-To: <539264@nixpkgs.nixlore.dev>
References: <539264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539264/commits/769423c000eff6f5cc292b1b69b522955cc9ce7d
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two darwin packaging bugs prevented the macOS viewer from installing:

1. The postPatch appends `mv "$APPROOT" "$SRCDIR/"` to release/makemacapp.in,
   but the script ends with `exit`, which fires an EXIT trap that `rm -rf`s
   the temp dir. The appended move was unreachable dead code after `exit`, so
   the freshly built `TigerVNC.app` was deleted before it could be staged.
   Extend the gawk filter to also drop the trailing `exit` so the move runs.

2. postInstall looked for `TigerVNC Viewer ${version}.app`, but upstream's
   APPROOT is `TigerVNC.app`. Update the move and the wrapper's `open` path.

Now that FLTK installs a usable CMake config on darwin (previous commit),
these two fixes let tigervnc configure, build, and install the viewer .app
end-to-end, so drop `broken = stdenv.hostPlatform.isDarwin`.

Assisted-by: Claude-Code:GLM-5.2
---
 pkgs/by-name/ti/tigervnc/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 8830f9d8ca01..168a4a152477 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -70,9 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
          --replace-fail '"/usr/bin/ssh' '"${openssh}/bin/ssh'
       source_top="$(pwd)"
     ''
+    # On Mac, do not build a .dmg, instead move the built .app to the source dir.
+    # Also drop the script's trailing `exit`: it fires an EXIT trap that
+    # `rm -rf`s the temp dir, which would delete the .app before the move we
+    # append below can run (the move would otherwise be unreachable dead code
+    # after `exit`).
     + ''
-      # On Mac, do not build a .dmg, instead copy the .app to the source dir
-      gawk -i inplace 'BEGIN { del=0 } /hdiutil/ { del=2 } del<=0 { print } /$VERSION.dmg/ { del -= 1 }' release/makemacapp.in
+      gawk -i inplace 'BEGIN { del=0 } /hdiutil/ { del=2 } /^exit$/ { next } del<=0 { print } /$VERSION.dmg/ { del -= 1 }' release/makemacapp.in
       echo "mv \"\$APPROOT\" \"\$SRCDIR/\"" >> release/makemacapp.in
     '';
 
@@ -143,10 +147,10 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications
-      mv 'TigerVNC Viewer ${finalAttrs.version}.app' $out/Applications/
+      mv 'TigerVNC.app' $out/Applications/
       rm $out/bin/vncviewer
       echo "#!/usr/bin/env bash
-      open $out/Applications/TigerVNC\ Viewer\ ${finalAttrs.version}.app --args \$@" >> $out/bin/vncviewer
+      open $out/Applications/TigerVNC.app --args \$@" >> $out/bin/vncviewer
       chmod +x $out/bin/vncviewer
     '';
 
@@ -219,7 +223,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fork of tightVNC, made in cooperation with VirtualGL";
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     # Prevent a store collision.
     priority = 4;
     mainProgram = "vncviewer";
