From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zelda64recomp: fix controllerdb clobber
Date: Sun, 23 Aug 2026 15:56:22 +0000
Message-ID: <555784.patch.c7a306f51515@nixpkgs.nixlore.dev>
In-Reply-To: <555784@nixpkgs.nixlore.dev>
References: <555784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555784/commits/c7a306f51515674788727d45198772b7084fb024
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zelda64recomp/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
index 53000e040a01..f38f86a5b23c 100644
--- a/pkgs/by-name/ze/zelda64recomp/package.nix
+++ b/pkgs/by-name/ze/zelda64recomp/package.nix
@@ -115,11 +115,9 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     installBin Zelda64Recompiled
-    install -Dm644 -t $out/share ../recompcontrollerdb.txt
+    install -Dm644 -t $out/share/zelda64recomp ../recompcontrollerdb.txt
     install -Dm644 ../icons/512.png $out/share/icons/hicolor/scalable/apps/zelda64recomp.png
-    cp -r ../assets $out/share/
-    ln -s $out/share/recompcontrollerdb.txt $out/bin/recompcontrollerdb.txt
-    ln -s $out/share/assets $out/bin/assets
+    cp -r ../assets $out/share/zelda64recomp/
 
     install -Dm644 -t $out/share/licenses/zelda64recomp ../COPYING
     install -Dm644 -t $out/share/licenses/zelda64recomp/N64ModernRuntime ../lib/N64ModernRuntime/COPYING
@@ -136,12 +134,11 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
      )
   '';
 
-  # This is needed as Zelda64Recompiled will segfault when not run from the same
-  # directory as the binary. It also used to exit when run without X11. Recent rt64
-  # updates enabled wayland support, but leave the option to disable this on the
-  # application level if desired.
+  # This is needed as Zelda64Recompiled used to exit when run without X11.
+  # Recent rt64 updates enabled wayland support, but leave the option to disable
+  # this on the application level if desired.
   postFixup = ''
-    wrapProgram $out/bin/Zelda64Recompiled --chdir "$out/bin/" \
+    wrapProgram $out/bin/Zelda64Recompiled --chdir "$out/share/zelda64recomp" \
         ${lib.optionalString forceX11 "--set SDL_VIDEODRIVER x11"}
   '';
 
