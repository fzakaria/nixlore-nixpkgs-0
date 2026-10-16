From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: remove LD_LIBRARY_PATH hack
Date: Fri, 16 Oct 2026 22:41:34 +0000
Message-ID: <575019.patch.517cf239a895@nixpkgs.nixlore.dev>
In-Reply-To: <575019@nixpkgs.nixlore.dev>
References: <575019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575019/commits/517cf239a8951b35afd5ec1c6c7e0952cd104618
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary after 40000008f2a5f2657938d9758b8fa52d428a4d3a.

We can also exclude the bundled JavaFX JARs from the result, since we
use Nixpkgs'.
---
 pkgs/by-name/ma/maptool/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index 7d4dcbec66bb..091cd5c02b2a 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -2,7 +2,6 @@
   lib,
   copyDesktopItems,
   fetchurl,
-  ffmpeg,
   gitUpdater,
   jre,
   libarchive,
@@ -117,6 +116,7 @@ stdenvNoCC.mkDerivation {
     dest=$out/${appClasspath}
     install -dm755 "$dest"
     bsdtar -xf "$src" -C "$dest" --strip-components 4 opt/maptool/lib/app/{'*.jar',readme}
+    rm -rf "$dest"/javafx-*.jar
 
     dest=$out/share/icons/hicolor/256x256/apps
     install -dm755 "$dest"
@@ -126,7 +126,6 @@ stdenvNoCC.mkDerivation {
     install -dm755 "$dest"
     makeWrapper ${lib.getExe jre} "$dest"/${binName} \
       "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \
       --add-flags "${lib.concatStringsSep " " jvmArgs} net.rptools.maptool.client.LaunchInstructions"
 
     runHook postInstall
