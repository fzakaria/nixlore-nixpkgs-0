From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] banjorecomp: fix controllerdb clobber
Date: Sun, 23 Aug 2026 15:56:19 +0000
Message-ID: <555784.patch.12d2e80cdd67@nixpkgs.nixlore.dev>
In-Reply-To: <555784@nixpkgs.nixlore.dev>
References: <555784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555784/commits/12d2e80cdd670ea7070814881cb2aca83f21092f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banjorecomp/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/banjorecomp/package.nix b/pkgs/by-name/ba/banjorecomp/package.nix
index 398a5df3a2bc..1427ed66730c 100644
--- a/pkgs/by-name/ba/banjorecomp/package.nix
+++ b/pkgs/by-name/ba/banjorecomp/package.nix
@@ -115,11 +115,9 @@ llvmPackages_21.stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     installBin BanjoRecompiled
-    install -Dm644 -t $out/share ../recompcontrollerdb.txt
+    install -Dm644 -t $out/share/banjorecomp ../recompcontrollerdb.txt
     install -Dm644 ../icons/app.png $out/share/icons/hicolor/512x512/apps/BanjoRecompiled.png
-    cp -r ../assets $out/share/
-    ln -s $out/share/recompcontrollerdb.txt $out/bin/recompcontrollerdb.txt
-    ln -s $out/share/assets $out/bin/assets
+    cp -r ../assets $out/share/banjorecomp/
 
     install -Dm644 -t $out/share/licenses/banjorecomp ../COPYING
     install -Dm644 -t $out/share/licenses/banjorecomp/N64ModernRuntime ../lib/N64ModernRuntime/COPYING
@@ -134,9 +132,8 @@ llvmPackages_21.stdenv.mkDerivation (finalAttrs: {
      )
   '';
 
-  # The game will segfault when not run from the same directory as the binary.
   postFixup = ''
-    wrapProgram $out/bin/BanjoRecompiled --chdir "$out/bin/"
+    wrapProgram $out/bin/BanjoRecompiled --chdir "$out/share/banjorecomp"
   '';
 
   meta = {
