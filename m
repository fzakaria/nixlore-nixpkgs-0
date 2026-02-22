From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiji: move icon to spec-compliant location
Date: Sun, 22 Feb 2026 00:47:35 +0000
Message-ID: <492906.patch.b50d43209f8d@nixpkgs.nixlore.dev>
In-Reply-To: <492906@nixpkgs.nixlore.dev>
References: <492906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492906/commits/b50d43209f8d5f5b765430d342f01cf7e0b2b017
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiji/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
index f1e5b74d251f..3c47b001a455 100644
--- a/pkgs/by-name/fi/fiji/package.nix
+++ b/pkgs/by-name/fi/fiji/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,fiji,share/pixmaps}
+    mkdir -p $out/{bin,fiji,share/icons/hicolor/256x256/apps}
 
     cp -R * $out/fiji
     rm -f $out/fiji/jars/imagej-updater-*.jar
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set JAVA_HOME ${jdk11.home} \
       ''${gappsWrapperArgs[@]}
 
-    ln $out/fiji/images/icon.png $out/share/pixmaps/fiji.png
+    ln $out/fiji/images/icon.png $out/share/icons/hicolor/256x256/apps/fiji.png
 
     runHook postInstall
   '';
