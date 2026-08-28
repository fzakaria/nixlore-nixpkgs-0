From: "KupferLunge" <230727651+BreathOfArsenic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fiji: moved-GAppsWrapper-to-preFixup
Date: Fri, 28 Aug 2026 03:11:53 +0000
Message-ID: <557238.patch.6c19bbc54036@nixpkgs.nixlore.dev>
In-Reply-To: <557238@nixpkgs.nixlore.dev>
References: <557238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557238/commits/6c19bbc54036df2848124303ebf7a358505a28d4
X-GitHub-Login: BreathOfArsenic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes GLib Error on file -> open
XDG_DATA_DIRS and other gappsWrapperArgs are correctly wraped now
---
 pkgs/by-name/fi/fiji/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
index 8e6385ea541e..cc44f38de10a 100644
--- a/pkgs/by-name/fi/fiji/package.nix
+++ b/pkgs/by-name/fi/fiji/package.nix
@@ -74,13 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper $out/bin/.fiji-launcher-hack $out/bin/fiji \
       --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
       --set JAVA_HOME ${jdk11.home} \
-      ''${gappsWrapperArgs[@]}
 
     ln $out/fiji/images/icon.png $out/share/icons/hicolor/256x256/apps/fiji.png
 
     runHook postInstall
   '';
 
+  preFixup = ''
+    wrapProgram $out/bin/fiji ''${gappsWrapperArgs[@]}
+  '';
+
   meta = {
     homepage = "https://imagej.net/software/fiji/";
     description = "Batteries-included distribution of ImageJ2, bundling a lot of plugins which facilitate scientific image analysis";
