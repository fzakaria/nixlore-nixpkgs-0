From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Tue, 08 Dec 2026 06:42:53 +0000
Message-ID: <596297.c7508565644@nixpkgs.nixlore.dev>
In-Reply-To: <596297@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#issuecomment-7508565644
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds with this change:

```diff
diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index 5acba321639b..85b8fb873be5 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -38,13 +38,13 @@ let
     ];

     buildPhase = ''
-      ant bootstrap-workspace
-      ant resolve
+      ant -Divy.default.ivy.user.dir="$NIX_BUILD_TOP/.ivy2" bootstrap-workspace
+      ant -Divy.default.ivy.user.dir="$NIX_BUILD_TOP/.ivy2" resolve
     '';

     installPhase = ''
       mkdir -p $out/lib
-      cp -r /build/.ivy2/* $out/lib
+      cp -r $NIX_BUILD_TOP/.ivy2/* $out/lib
       cp -r tools/ $out/lib
       # Remove timestamps from various files
       sed -r -i "/^#(Mon|Tue|Wed|Thu|Fri|Sat|Sun).*/d" $(find $out/lib -type f -name \*.properties)
@@ -56,7 +56,7 @@ let

     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-A0MVkTiilm44m2WgefpHOV5xbd0grtk+RnPP6p8y4Mw=";
+    outputHash = if stdenv.hostPlatform.isLinux then "sha256-A0MVkTiilm44m2WgefpHOV5xbd0grtk+RnPP6p8y4Mw=" else "sha256-NYrTfx2Fd8q9upi9ksqX6SCqbCrWkUyGB+FoNhgUGO8=";
     meta.sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };

@@ -73,10 +73,10 @@ stdenv.mkDerivation {
   ];

   postPatch = ''
-    mkdir -p /build/.ivy2/cache ./tools/
-    cp -r ${rdeps}/lib/cache/* /build/.ivy2/cache
+    mkdir -p $NIX_BUILD_TOP/.ivy2/cache ./tools/
+    cp -r ${rdeps}/lib/cache/* $NIX_BUILD_TOP/.ivy2/cache
     cp -r ${rdeps}/lib/tools/* ./tools/
-    chmod -R 755 /build/.ivy2/cache/
+    chmod -R 755 $NIX_BUILD_TOP/.ivy2/cache/
   '';

   nativeBuildInputs = [
@@ -89,19 +89,18 @@ stdenv.mkDerivation {

   buildPhase = ''
     runHook preBuild
-    ant dist -Doffline=true
+    ant dist -Doffline=true -Divy.default.ivy.user.dir="$NIX_BUILD_TOP/.ivy2"
     runHook postBuild
   '';

   installPhase = ''
-    cp -r native/linux/tested/usr/share $out
+    ${lib.optionalString stdenv.hostPlatform.isLinux "cp -r native/linux/tested/usr/share $out"}
     install -Dm644 ./dist/josm-custom.jar $out/share/josm/josm.jar

     # Add libXxf86vm to path because it is needed by at least Kendzi3D plugin
     # The GTK file chooser needs the gtk3 gsettings schemas
-    makeWrapper ${jre}/bin/java $out/bin/josm \
+    makeWrapper ${jre}/bin/java $out/bin/josm ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix LD_LIBRARY_PATH ":" "${libxxf86vm}/lib"''} \
       --add-flags "${baseJavaOpts} ${extraJavaOpts} -jar $out/share/josm/josm.jar" \
-      --prefix LD_LIBRARY_PATH ":" '${libxxf86vm}/lib' \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
       --prefix _JAVA_AWT_WM_NONREPARENTING : 1 \
       --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
```
