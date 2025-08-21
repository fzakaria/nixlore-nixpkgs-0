From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] tlaplus-toolbox: move to by-name
Date: Thu, 21 Aug 2025 16:51:36 +0000
Message-ID: <435614.patch.d3967f76ddb8@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/d3967f76ddb8eb9343884df540e4e3b19a5f3e63
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/tlaplus/toolbox.nix         | 112 ------------------
 pkgs/by-name/tl/tlaplus-toolbox/package.nix   | 112 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 4 files changed, 113 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/tlaplus/toolbox.nix
 create mode 100644 pkgs/by-name/tl/tlaplus-toolbox/package.nix

diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
deleted file mode 100644
index 15e9e1857a14..000000000000
--- a/pkgs/applications/science/logic/tlaplus/toolbox.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  fetchzip,
-  makeShellWrapper,
-  makeDesktopItem,
-  stdenv,
-  gtk3,
-  libXtst,
-  glib,
-  zlib,
-  wrapGAppsHook3,
-}:
-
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
-
-in
-stdenv.mkDerivation rec {
-  pname = "tla-toolbox";
-  version = "1.7.1";
-  src = fetchzip {
-    url = "https://tla.msr-inria.inria.fr/tlatoolbox/products/TLAToolbox-${version}-linux.gtk.x86_64.zip";
-    sha256 = "02a2y2mkfab5cczw8g604m61h4xr0apir49zbd1aq6mmgcgngw80";
-  };
-
-  buildInputs = [ gtk3 ];
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    wrapGAppsHook3
-  ];
-
-  dontWrapGApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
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
-
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath "${lib.makeLibraryPath [ zlib ]}:$(patchelf --print-rpath $(find "$out/toolbox" -name java))" \
-      "$(find "$out/toolbox" -name java)"
-
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      "$(find "$out/toolbox" -name jspawnhelper)"
-
-    makeShellWrapper $out/toolbox/toolbox $out/bin/tla-toolbox \
-      --chdir "$out/toolbox" \
-      --add-flags "-data ~/.tla-toolbox" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          gtk3
-          libXtst
-          glib
-          zlib
-        ]
-      }"  \
-      "''${gappsWrapperArgs[@]}"
-
-    echo -e "\nCreating TLA Toolbox icons..."
-    pushd "$src"
-    for icon_in in $(find . -path "./plugins/*/icons/full/etool16/tla_launch_check_wiz_*.png")
-    do
-      icon_size=$(echo $icon_in | grep -Po "wiz_\K[0-9]+")
-      icon_out="$out/share/icons/hicolor/$icon_size""x$icon_size/apps/tla-toolbox.png"
-      mkdir -p "$(dirname $icon_out)"
-      cp "$icon_in" "$icon_out"
-    done
-    popd
-
-    echo -e "\nCreating TLA Toolbox desktop entry..."
-    cp -r "${desktopItem}/share/applications"* "$out/share/applications"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://research.microsoft.com/en-us/um/people/lamport/tla/toolbox.html";
-    description = "IDE for the TLA+ tools";
-    mainProgram = "tla-toolbox";
-    longDescription = ''
-      Integrated development environment for the TLA+ tools, based on Eclipse. You can use it
-      to create and edit your specs, run the PlusCal translator, view the pretty-printed
-      versions of your modules, run the TLC model checker, and run TLAPS, the TLA+ proof system.
-    '';
-    # http://lamport.azurewebsites.net/tla/license.html
-    license = with lib.licenses; [ mit ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
new file mode 100644
index 000000000000..15e9e1857a14
--- /dev/null
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  fetchzip,
+  makeShellWrapper,
+  makeDesktopItem,
+  stdenv,
+  gtk3,
+  libXtst,
+  glib,
+  zlib,
+  wrapGAppsHook3,
+}:
+
+let
+  desktopItem = makeDesktopItem rec {
+    name = "TLA+Toolbox";
+    exec = "tla-toolbox";
+    icon = "tla-toolbox";
+    comment = "IDE for TLA+";
+    desktopName = name;
+    genericName = comment;
+    categories = [ "Development" ];
+    startupWMClass = "TLA+ Toolbox";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "tla-toolbox";
+  version = "1.7.1";
+  src = fetchzip {
+    url = "https://tla.msr-inria.inria.fr/tlatoolbox/products/TLAToolbox-${version}-linux.gtk.x86_64.zip";
+    sha256 = "02a2y2mkfab5cczw8g604m61h4xr0apir49zbd1aq6mmgcgngw80";
+  };
+
+  buildInputs = [ gtk3 ];
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp -r "$src" "$out/toolbox"
+    chmod -R +w "$out/toolbox"
+
+    fixupPhase
+    gappsWrapperArgsHook
+
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      "$out/toolbox/toolbox"
+
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      --set-rpath "${lib.makeLibraryPath [ zlib ]}:$(patchelf --print-rpath $(find "$out/toolbox" -name java))" \
+      "$(find "$out/toolbox" -name java)"
+
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      "$(find "$out/toolbox" -name jspawnhelper)"
+
+    makeShellWrapper $out/toolbox/toolbox $out/bin/tla-toolbox \
+      --chdir "$out/toolbox" \
+      --add-flags "-data ~/.tla-toolbox" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          gtk3
+          libXtst
+          glib
+          zlib
+        ]
+      }"  \
+      "''${gappsWrapperArgs[@]}"
+
+    echo -e "\nCreating TLA Toolbox icons..."
+    pushd "$src"
+    for icon_in in $(find . -path "./plugins/*/icons/full/etool16/tla_launch_check_wiz_*.png")
+    do
+      icon_size=$(echo $icon_in | grep -Po "wiz_\K[0-9]+")
+      icon_out="$out/share/icons/hicolor/$icon_size""x$icon_size/apps/tla-toolbox.png"
+      mkdir -p "$(dirname $icon_out)"
+      cp "$icon_in" "$icon_out"
+    done
+    popd
+
+    echo -e "\nCreating TLA Toolbox desktop entry..."
+    cp -r "${desktopItem}/share/applications"* "$out/share/applications"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://research.microsoft.com/en-us/um/people/lamport/tla/toolbox.html";
+    description = "IDE for the TLA+ tools";
+    mainProgram = "tla-toolbox";
+    longDescription = ''
+      Integrated development environment for the TLA+ tools, based on Eclipse. You can use it
+      to create and edit your specs, run the PlusCal translator, view the pretty-printed
+      versions of your modules, run the TLC model checker, and run TLAPS, the TLA+ proof system.
+    '';
+    # http://lamport.azurewebsites.net/tla/license.html
+    license = with lib.licenses; [ mit ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97dcb738c696..3c386be4aed3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2032,6 +2032,7 @@ mapAliases {
   tkcvs = tkrev; # Added 2022-03-07
   tkgate = throw "'tkgate' has been removed as it is unmaintained"; # Added 2025-05-17
   tkimg = tclPackages.tkimg; # Added 2024-10-02
+  tlaplusToolbox = tlaplus-toolbox; # Added 2025-08-21
   todiff = throw "'todiff' was removed due to lack of known users"; # Added 2025-01-25
   toil = throw "toil was removed as it was broken and requires obsolete versions of libraries"; # Added 2024-09-22
   tokodon = plasma5Packages.tokodon;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54fcd4bae61d..7147770e9cf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15115,7 +15115,6 @@ with pkgs;
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml;
   };
-  tlaplusToolbox = callPackage ../applications/science/logic/tlaplus/toolbox.nix { };
 
   ### SCIENCE / ENGINEERING
 
