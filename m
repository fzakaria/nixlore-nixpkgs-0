From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: restructure of icon install, addition of 48px icons
Date: Fri, 15 Aug 2025 11:40:15 +0000
Message-ID: <433968.patch.3548ae103e64@nixpkgs.nixlore.dev>
In-Reply-To: <433968@nixpkgs.nixlore.dev>
References: <433968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433968/commits/3548ae103e64c37094668228d4a17a3849d314f5
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 06baea3e7fa4..5386e37d8ffb 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -96,12 +96,27 @@ stdenv.mkDerivation (finalAttrs: {
     install -D res/share/batch/freedesktop_integration/KDE-servicemenus/KDE3-konqueror/*.desktop -t $out/share/apps/konqueror/servicemenus
 
     # Install desktop entries's icons
-    mkdir -p $out/share/icons/hicolor/256x256/apps
-    ln -s $out/share/peazip/icons/peazip.png -t $out/share/icons/hicolor/256x256/apps/
-    mkdir $out/share/icons/hicolor/256x256/mimetypes
-    ln -s $out/share/peazip/icons/peazip_{7z,zip,cd}.png $out/share/icons/hicolor/256x256/mimetypes/
-    mkdir $out/share/icons/hicolor/256x256/actions
-    ln -s $out/share/peazip/icons/peazip_{add,extract,convert}.png $out/share/icons/hicolor/256x256/actions/
+    for size in {48,256}; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      mkdir $out/share/icons/hicolor/"$size"x"$size"/mimetypes
+      mkdir $out/share/icons/hicolor/"$size"x"$size"/actions
+    done
+
+    pushd res/share/batch/freedesktop_integration
+
+    cp peazip.png $out/share/icons/hicolor/256x256/apps/
+    pushd additional-desktop-files
+    cp peazip_{7z,cd,zip}.png $out/share/icons/hicolor/256x256/mimetypes/
+    cp peazip_{add,extract,convert}.png $out/share/icons/hicolor/256x256/actions/
+    popd
+
+    pushd alternative-icons/48px
+    # for some reason the maintainer only made 48px version of *some* icons
+    cp peazip.png $out/share/icons/hicolor/48x48/apps/
+    cp peazip_{add,extract}.png $out/share/icons/hicolor/48x48/actions/
+    popd
+
+    popd
 
     runHook postInstall
   '';
