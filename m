From: "jc29994" <15376181+jc29994@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everforest-gtk-theme: Expose variants options
Date: Fri, 24 Apr 2026 03:24:04 +0000
Message-ID: <512978.patch.4b402c5570d1@nixpkgs.nixlore.dev>
In-Reply-To: <512978@nixpkgs.nixlore.dev>
References: <512978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512978/commits/4b402c5570d1d1f5df62fe68e9cb79c0788cd77c
X-GitHub-Login: jc29994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the format of other gtk themes e.g. gruvbox, nightfox, etc.
Variants can be changed when calling the package or left as default.
Note, by default no icons are installed.
---
 .../ev/everforest-gtk-theme/package.nix       | 178 ++++++++++++------
 1 file changed, 123 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
index 62b4062e4b16..2173cd92e2b8 100644
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
@@ -5,74 +5,142 @@
   gtk3,
   nix-update-script,
   sassc,
+  colorVariants ? [ ],
+  sizeVariants ? [ ],
+  themeVariants ? [ ],
+  tweakVariants ? [ ],
+  iconVariants ? [ ],
 }:
 
-stdenvNoCC.mkDerivation {
+let
   pname = "everforest-gtk-theme";
-  version = "0-unstable-2025-10-23";
-
-  src = fetchFromGitHub {
-    owner = "Fausto-Korpsvart";
-    repo = "Everforest-GTK-Theme";
-    rev = "9b8be4d6648ae9eaae3dd550105081f8c9054825";
-    hash = "sha256-XHO6NoXJwwZ8gBzZV/hJnVq5BvkEKYWvqLBQT00dGdE=";
-  };
-
-  patches = [
-    # remove when merged
-    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/34
-    ./fix-install-script.patch
-    # remove when merged
-    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/35
-    ./gtk3-remove-border-spacing.patch
-    # The GTK2 themes need an engine that is no longer packaged.
-    # Replace with --no-gtk2 once merged:
-    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/36
-    ./remove-gtk2.patch
-  ];
 
-  nativeBuildInputs = [
-    gtk3
-    sassc
+  colorVariantList = [
+    "dark"
+    "light"
+  ];
+  sizeVariantList = [
+    "compact"
+    "standard"
+  ];
+  themeVariantList = [
+    "default"
+    "green"
+    "grey"
+    "orange"
+    "pink"
+    "purple"
+    "red"
+    "teal"
+    "yellow"
+    "all"
+  ];
+  tweakVariantList = [
+    "medium"
+    "soft"
+    "black"
+    "float"
+    "outline"
+    "macos"
   ];
+  iconVariantList = [
+    "Dark"
+    "Light"
+  ];
+in
+lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib.checkListOfEnum
+  "${pname}: sizeVariants"
+  sizeVariantList
+  sizeVariants
+  lib.checkListOfEnum
+  "${pname}: themeVariants"
+  themeVariantList
+  themeVariants
+  lib.checkListOfEnum
+  "${pname}: tweakVariants"
+  tweakVariantList
+  tweakVariants
+  lib.checkListOfEnum
+  "${pname}: iconVariants"
+  iconVariantList
+  iconVariants
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-10-23";
+
+    src = fetchFromGitHub {
+      owner = "Fausto-Korpsvart";
+      repo = "Everforest-GTK-Theme";
+      rev = "9b8be4d6648ae9eaae3dd550105081f8c9054825";
+      hash = "sha256-XHO6NoXJwwZ8gBzZV/hJnVq5BvkEKYWvqLBQT00dGdE=";
+    };
+
+    patches = [
+      # remove when merged
+      # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/34
+      ./fix-install-script.patch
+      # remove when merged
+      # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/35
+      ./gtk3-remove-border-spacing.patch
+      # The GTK2 themes need an engine that is no longer packaged.
+      # Replace with --no-gtk2 once merged:
+      # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/36
+      ./remove-gtk2.patch
+    ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
+    nativeBuildInputs = [
+      gtk3
+      sassc
+    ];
 
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-  dontDropIconThemeCache = true;
+    __structuredAttrs = true;
+    strictDeps = true;
 
-  postPatch = ''
-    patchShebangs themes/install.sh
-  '';
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true;
+    dontDropIconThemeCache = true;
 
-  installPhase = ''
-    runHook preInstall
+    postPatch = ''
+      patchShebangs themes/install.sh
+    '';
 
-    mkdir -p "$out/share/"{themes,icons}
+    installPhase = ''
+      runHook preInstall
 
-    cp -a icons/* "$out/share/icons/"
+      mkdir -p "$out/share/"{themes,icons}
 
-    for theme in "$out/share/icons/"*; do
-      gtk-update-icon-cache "$theme"
-    done
+      cd themes
+      ./install.sh --name Everforest \
+      ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
+      ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
+      ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
+      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
+      --dest "$out/share/themes"
+      cd ..
 
-    cd themes
-    ./install.sh --name Everforest --theme all --dest "$out/share/themes"
-    cd ..
+      ${lib.optionalString (iconVariants != [ ]) ''
+        cd icons
+        mkdir -p $out/share/icons
+        cp -a ${toString (map (v: "Everforest-${v}") iconVariants)} $out/share/icons/
+        for theme in "$out/share/icons/"*; do
+          gtk-update-icon-cache "$theme"
+        done
+        cd ..
+      ''}
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
-  meta = {
-    description = "Everforest colour palette for GTK";
-    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ poz ];
-    platforms = lib.platforms.all;
-  };
-}
+    meta = {
+      description = "Everforest colour palette for GTK";
+      homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
+      license = lib.licenses.gpl3Only;
+      maintainers = with lib.maintainers; [ poz ];
+      platforms = lib.platforms.all;
+    };
+  }
