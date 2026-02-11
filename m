From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: to finalAttrs, clean-up
Date: Wed, 11 Feb 2026 21:26:21 +0000
Message-ID: <489542.patch.2de7ecb40266@nixpkgs.nixlore.dev>
In-Reply-To: <489542@nixpkgs.nixlore.dev>
References: <489542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489542/commits/2de7ecb40266d196af3b3ffdaa5c8c5bdcc9133a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 179 +++++++++++++--------------
 1 file changed, 87 insertions(+), 92 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index a55f6ca8e712..8dea6fa9d775 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -1,19 +1,103 @@
 {
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   lib,
   makeWrapper,
   electron,
   makeDesktopItem,
+  copyDesktopItems,
   imagemagick,
   writeScript,
   _7zz,
   commandLineArgs ? "",
 }:
 let
+  icon = fetchurl {
+    url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
+    hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "obsidian";
   version = "1.11.5";
-  appname = "Obsidian";
+
+  src =
+    let
+      filename =
+        if stdenvNoCC.hostPlatform.isDarwin then
+          "Obsidian-${finalAttrs.version}.dmg"
+        else
+          "obsidian-${finalAttrs.version}.tar.gz";
+    in
+    fetchurl {
+      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${finalAttrs.version}/${filename}";
+      hash =
+        if stdenvNoCC.hostPlatform.isDarwin then
+          "sha256-5orx4Fbf7t87dPC4lHO205tnLZ5zhtpxKGOIAva9K/Q="
+        else
+          "sha256-j1hMEey5Z0gHkOZTGWdDQL/NKjT7S3qVu3Cpb88Zq68=";
+    };
+
+  sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Obsidian.app";
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    imagemagick
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    _7zz
+  ];
+
+  installPhase = lib.concatStringsSep "\n" [
+    "runHook preInstall"
+    (lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      mkdir -p $out/bin
+
+      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
+        --add-flags $out/share/obsidian/app.asar \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
+
+      install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
+      install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
+
+      for size in 16 24 32 48 64 128 256 512; do
+        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+        magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
+      done
+    '')
+    (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+      mkdir -p $out/{Applications/Obsidian.app,bin}
+      cp -R . $out/Applications/Obsidian.app
+      makeWrapper $out/Applications/Obsidian.app/Contents/MacOS/Obsidian $out/bin/obsidian
+    '')
+    "runHook postInstall"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "obsidian";
+      desktopName = "Obsidian";
+      comment = "Knowledge base";
+      icon = "obsidian";
+      exec = "obsidian %u";
+      categories = [ "Office" ];
+      mimeTypes = [ "x-scheme-handler/obsidian" ];
+    })
+  ];
+
+  passthru.updateScript = writeScript "updater" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+    set -eu -o pipefail
+    latestVersion="$(curl -sS https://raw.githubusercontent.com/obsidianmd/obsidian-releases/master/desktop-releases.json | jq -r '.latestVersion')"
+    update-source-version obsidian "$latestVersion"
+  '';
+
   meta = {
     description = "Powerful knowledge base that works on top of a local folder of plain text Markdown files";
     homepage = "https://obsidian.md";
@@ -36,93 +120,4 @@ let
       "aarch64-darwin"
     ];
   };
-
-  filename =
-    if stdenv.hostPlatform.isDarwin then "Obsidian-${version}.dmg" else "obsidian-${version}.tar.gz";
-  src = fetchurl {
-    url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
-    hash =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-5orx4Fbf7t87dPC4lHO205tnLZ5zhtpxKGOIAva9K/Q="
-      else
-        "sha256-j1hMEey5Z0gHkOZTGWdDQL/NKjT7S3qVu3Cpb88Zq68=";
-  };
-
-  icon = fetchurl {
-    url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
-    hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "obsidian";
-    desktopName = "Obsidian";
-    comment = "Knowledge base";
-    icon = "obsidian";
-    exec = "obsidian %u";
-    categories = [ "Office" ];
-    mimeTypes = [ "x-scheme-handler/obsidian" ];
-  };
-
-  linux = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      desktopItem
-      icon
-      meta
-      ;
-    nativeBuildInputs = [
-      makeWrapper
-      imagemagick
-    ];
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/bin
-      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
-        --add-flags $out/share/obsidian/app.asar \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
-      install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
-      install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
-      install -m 444 -D "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
-      for size in 16 24 32 48 64 128 256 512; do
-        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-        magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
-      done
-      runHook postInstall
-    '';
-
-    passthru.updateScript = writeScript "updater" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl jq common-updater-scripts
-      set -eu -o pipefail
-      latestVersion="$(curl -sS https://raw.githubusercontent.com/obsidianmd/obsidian-releases/master/desktop-releases.json | jq -r '.latestVersion')"
-      update-source-version obsidian "$latestVersion"
-    '';
-  };
-
-  darwin = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      appname
-      meta
-      ;
-    sourceRoot = "${appname}.app";
-    nativeBuildInputs = [
-      makeWrapper
-      _7zz
-    ];
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/{Applications/${appname}.app,bin}
-      cp -R . $out/Applications/${appname}.app
-      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
-      runHook postInstall
-    '';
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
+})
