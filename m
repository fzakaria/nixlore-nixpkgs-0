From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjk: add darwin support
Date: Tue, 18 Nov 2025 05:26:04 +0000
Message-ID: <462784.patch.7732d71d6c37@nixpkgs.nixlore.dev>
In-Reply-To: <462784@nixpkgs.nixlore.dev>
References: <462784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462784/commits/7732d71d6c379a2e92ed05a62e4454e699e479a9
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 94 +++++++++++++++++++++---------
 1 file changed, 68 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index eb21e40db584..fd5344648179 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation {
 
   outputs = [
     "out"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "openjo"
     "openja"
   ];
@@ -83,40 +85,80 @@ stdenv.mkDerivation {
     "-DBuildJK2SPEngine:BOOL=ON"
     "-DBuildJK2SPGame:BOOL=ON"
     "-DBuildJK2SPRdVanilla:BOOL=ON"
+  ]
+  # Otherwise will fall with `not found <fp.h>`
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DUseInternalJPEG:BOOL=OFF"
+    "-DUseInternalPNG:BOOL=OFF"
   ];
 
-  postInstall = ''
-    mkdir -p $out/bin $openja/bin $openjo/bin
-    mkdir -p $openja/share/applications $openjo/share/applications
-    mkdir -p $openja/share/icons/hicolor/128x128/apps $openjo/share/icons/hicolor/128x128/apps
-    mkdir -p $openja/opt $openjo/opt
-    mv $out/opt/JediAcademy $openja/opt/
-    mv $out/opt/JediOutcast $openjo/opt/
-    jaPrefix=$openja/opt/JediAcademy
-    joPrefix=$openjo/opt/JediOutcast
-
-    makeWrapper $jaPrefix/openjk.* $openja/bin/jamp --chdir "$jaPrefix"
-    makeWrapper $jaPrefix/openjk_sp.* $openja/bin/jasp --chdir "$jaPrefix"
-    makeWrapper $jaPrefix/openjkded.* $openja/bin/openjkded --chdir "$jaPrefix"
-    makeWrapper $joPrefix/openjo_sp.* $openjo/bin/josp --chdir "$joPrefix"
-
-    cp $src/shared/icons/OpenJK_Icon_128.png $openjo/share/icons/hicolor/128x128/apps
-    cp $src/shared/icons/OpenJK_Icon_128.png $openja/share/icons/hicolor/128x128/apps
-    ln -s ${jamp}/share/applications/* $openja/share/applications
-    ln -s ${jasp}/share/applications/* $openja/share/applications
-    ln -s ${josp}/share/applications/* $openjo/share/applications
-    ln -s $openja/bin/* $out/bin
-    ln -s $openjo/bin/* $out/bin
-    rm -rf $out/opt
+  postInstall =
+    if stdenv.hostPlatform.isLinux then
+      ''
+        mkdir -p $out/bin $openja/bin $openjo/bin
+        mkdir -p $openja/share/applications $openjo/share/applications
+        mkdir -p $openja/share/icons/hicolor/128x128/apps $openjo/share/icons/hicolor/128x128/apps
+        mkdir -p $openja/opt $openjo/opt
+        mv $out/opt/JediAcademy $openja/opt/
+        mv $out/opt/JediOutcast $openjo/opt/
+        jaPrefix=$openja/opt/JediAcademy
+        joPrefix=$openjo/opt/JediOutcast
+
+        makeWrapper $jaPrefix/openjk.* $openja/bin/jamp --chdir "$jaPrefix"
+        makeWrapper $jaPrefix/openjk_sp.* $openja/bin/jasp --chdir "$jaPrefix"
+        makeWrapper $jaPrefix/openjkded.* $openja/bin/openjkded --chdir "$jaPrefix"
+        makeWrapper $joPrefix/openjo_sp.* $openjo/bin/josp --chdir "$joPrefix"
+
+        cp $src/shared/icons/OpenJK_Icon_128.png $openjo/share/icons/hicolor/128x128/apps
+        cp $src/shared/icons/OpenJK_Icon_128.png $openja/share/icons/hicolor/128x128/apps
+        ln -s ${jamp}/share/applications/* $openja/share/applications
+        ln -s ${jasp}/share/applications/* $openja/share/applications
+        ln -s ${josp}/share/applications/* $openjo/share/applications
+        ln -s $openja/bin/* $out/bin
+        ln -s $openjo/bin/* $out/bin
+        rm -rf $out/opt
+      ''
+    else if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications $out/bin
+        mv $out/opt/JediOutcast/openjo_sp.*.app $out/Applications/openjo_sp.app
+        mv $out/opt/JediAcademy/openjk.*.app $out/Applications/openjk.app
+        mv $out/opt/JediAcademy/openjk_sp.*.app $out/Applications/openjk_sp.app
+        mv $out/opt/JediAcademy/openjkded.* $out/bin/openjkded
+        rm -rf $out/opt
+
+        makeWrapper $out/Applications/openjk.app/Contents/MacOS/openjk.* $out/bin/openjk \
+          --chdir $out/Applications/openjk.app/Contents/MacOS/
+
+        makeWrapper $out/Applications/openjk_sp.app/Contents/MacOS/openjk_sp.* $out/bin/openjk_sp \
+          --chdir $out/Applications/openjk_sp.app/Contents/MacOS/
+
+        makeWrapper $out/Applications/openjo_sp.app/Contents/MacOS/openjo_sp.* $out/bin/openjo_sp \
+          --chdir $out/Applications/openjo_sp.app/Contents/MacOS/
+      ''
+    else
+      throw "unsupported system";
+
+  # CMake is copying libraries, but their links are needed
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for app in openjk openjk_sp openjo_sp; do
+      pushd $out/Applications/$app.app/Contents/Frameworks/
+
+      rm *.dylib
+      ln -s ${SDL2}/lib/libSDL2.dylib libSDL2-2.0.0.dylib
+      ln -s ${zlib}/lib/libz.dylib libz.dylib
+
+      popd
+    done
   '';
 
   passthru.updateScript = unstableGitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Open-source engine for Star Wars Jedi Academy game";
     homepage = "https://github.com/JACoders/OpenJK";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    platforms = with lib.platforms; linux ++ darwin;
     maintainers = [ ];
   };
 }
