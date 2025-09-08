From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlaplus-toolbox: 1.7.1 -> 1.7.4
Date: Mon, 08 Sep 2025 11:25:12 +0000
Message-ID: <441183.patch.ec3cd6c50e95@nixpkgs.nixlore.dev>
In-Reply-To: <441183@nixpkgs.nixlore.dev>
References: <441183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441183/commits/ec3cd6c50e95ec41284196f234ee3877cac6fd43
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlaplus-toolbox/package.nix | 88 +++++++++------------
 1 file changed, 39 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
index 15e9e1857a14..35fe2d8ab99d 100644
--- a/pkgs/by-name/tl/tlaplus-toolbox/package.nix
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchzip,
+  fetchurl,
   makeShellWrapper,
   makeDesktopItem,
   stdenv,
@@ -9,63 +9,59 @@
   glib,
   zlib,
   wrapGAppsHook3,
+  copyDesktopItems,
+  bintools,
+  unzip,
 }:
 
-let
-  desktopItem = makeDesktopItem rec {
-    name = "TLA+Toolbox";
-    exec = "tla-toolbox";
-    icon = "tla-toolbox";
-    comment = "IDE for TLA+";
-    desktopName = name;
-    genericName = comment;
-    categories = [ "Development" ];
-    startupWMClass = "TLA+ Toolbox";
-  };
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tlaplus-toolbox";
+  version = "1.7.4";
 
-in
-stdenv.mkDerivation rec {
-  pname = "tla-toolbox";
-  version = "1.7.1";
-  src = fetchzip {
-    url = "https://tla.msr-inria.inria.fr/tlatoolbox/products/TLAToolbox-${version}-linux.gtk.x86_64.zip";
-    sha256 = "02a2y2mkfab5cczw8g604m61h4xr0apir49zbd1aq6mmgcgngw80";
+  src = fetchurl {
+    url = "https://tla.msr-inria.inria.fr/tlatoolbox/branches/${finalAttrs.version}/products/TLAToolbox-${finalAttrs.version}-linux.gtk.x86_64.zip";
+    hash = "sha256-eYK2cXJvLIQfkK+onromwhNfAmzWSyCZXCsEORxkjaU=";
   };
 
-  buildInputs = [ gtk3 ];
-
   nativeBuildInputs = [
+    copyDesktopItems
     makeShellWrapper
     wrapGAppsHook3
+    unzip
   ];
 
+  buildInputs = [ gtk3 ];
+
   dontWrapGApps = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "TLA+Toolbox";
+      exec = "tla-toolbox";
+      icon = "tla-toolbox";
+      comment = "IDE for TLA+";
+      desktopName = "TLA+Toolbox";
+      genericName = "IDE for TLA+";
+      categories = [ "Development" ];
+      startupWMClass = "TLA+ Toolbox";
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/bin"
-    cp -r "$src" "$out/toolbox"
-    chmod -R +w "$out/toolbox"
-
-    fixupPhase
-    gappsWrapperArgsHook
-
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      "$out/toolbox/toolbox"
+    mkdir -p "$out/bin" "$out/libexec"
+    cp -r . "$out/libexec/toolbox"
 
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath "${lib.makeLibraryPath [ zlib ]}:$(patchelf --print-rpath $(find "$out/toolbox" -name java))" \
-      "$(find "$out/toolbox" -name java)"
+    patchelf --set-interpreter ${bintools.dynamicLinker} "$out/libexec/toolbox/toolbox"
+    patchelf --set-interpreter ${bintools.dynamicLinker} \
+      --add-rpath "${lib.makeLibraryPath [ zlib ]}" \
+      "$(find "$out/libexec/toolbox" -name java)"
+    patchelf --set-interpreter ${bintools.dynamicLinker} \
+      "$(find "$out/libexec/toolbox" -name jspawnhelper)"
 
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      "$(find "$out/toolbox" -name jspawnhelper)"
-
-    makeShellWrapper $out/toolbox/toolbox $out/bin/tla-toolbox \
-      --chdir "$out/toolbox" \
+    makeShellWrapper $out/libexec/toolbox/toolbox $out/bin/tla-toolbox \
+      --chdir "$out/libexec/toolbox" \
       --add-flags "-data ~/.tla-toolbox" \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
@@ -78,18 +74,12 @@ stdenv.mkDerivation rec {
       "''${gappsWrapperArgs[@]}"
 
     echo -e "\nCreating TLA Toolbox icons..."
-    pushd "$src"
     for icon_in in $(find . -path "./plugins/*/icons/full/etool16/tla_launch_check_wiz_*.png")
     do
       icon_size=$(echo $icon_in | grep -Po "wiz_\K[0-9]+")
       icon_out="$out/share/icons/hicolor/$icon_size""x$icon_size/apps/tla-toolbox.png"
-      mkdir -p "$(dirname $icon_out)"
-      cp "$icon_in" "$icon_out"
+      install -D --mode=0644 "$icon_in" "$icon_out"
     done
-    popd
-
-    echo -e "\nCreating TLA Toolbox desktop entry..."
-    cp -r "${desktopItem}/share/applications"* "$out/share/applications"
 
     runHook postInstall
   '';
@@ -109,4 +99,4 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
   };
-}
+})
