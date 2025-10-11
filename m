From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caido: support for linux-aarch64 and Darwin platforms
Date: Sat, 11 Oct 2025 17:22:20 +0000
Message-ID: <451064.patch.fcbfbade2e28@nixpkgs.nixlore.dev>
In-Reply-To: <451064@nixpkgs.nixlore.dev>
References: <451064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451064/commits/fcbfbade2e28cf574cd48ceeb35c279109585495
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caido/package.nix | 178 ++++++++++++++++++++++++------
 1 file changed, 146 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index 0b72008251e7..94a6ac5e1865 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -5,10 +5,11 @@
   appimageTools,
   makeWrapper,
   autoPatchelfHook,
+  _7zz,
+  unzip,
   libgcc,
   appVariants ? [ ],
 }:
-
 let
   pname = "caido";
   appVariantList = [
@@ -16,52 +17,161 @@ let
     "desktop"
   ];
   version = "0.52.0";
+
+  system = stdenv.hostPlatform.system;
+  isLinux = stdenv.isLinux;
+  isDarwin = stdenv.isDarwin;
+
+  # CLI sources
+  cliSources = {
+    x86_64-linux = {
+      url = "https://caido.download/releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
+      hash = "sha256-gxB5GeJXTrPDGRXxKV3kdYQ0VgmmIeO8rggRPQlTDqw=";
+    };
+    aarch64-linux = {
+      url = "https://caido.download/releases/v${version}/caido-cli-v${version}-linux-aarch64.tar.gz";
+      hash = "sha256-VaYy3OkAeuxZ0+UFENOvFYowa9jExQd3WO7VFJ6kPMg=";
+    };
+    x86_64-darwin = {
+      url = "https://caido.download/releases/v${version}/caido-cli-v${version}-mac-x86_64.zip";
+      hash = "sha256-GhPKxkCJjhwafmXOgaCePCn3g1Mls+ZFu4xWBzVXaQo=";
+    };
+    aarch64-darwin = {
+      url = "https://caido.download/releases/v${version}/caido-cli-v${version}-mac-aarch64.zip";
+      hash = "sha256-R394RFaYHm8zi4gKuaP0Ljhybq/80MGYlTlld3tACdQ=";
+    };
+  };
+
+  # Desktop sources
+  desktopSources = {
+    x86_64-linux = {
+      url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-linux-x86_64.AppImage";
+      hash = "sha256-ANCMHJTeH0UyJvCpslbxc0I3BbfPfR7kr4UISWeo2ec=";
+    };
+    aarch64-linux = {
+      url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-linux-aarch64.AppImage";
+      hash = "sha256-tlNcxc+eh/Y0HrkMXWJ2SP+Lr5xfXJUAhZAgk7s/WRE=";
+    };
+    x86_64-darwin = {
+      url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-mac-x86_64.dmg";
+      hash = "sha256-c2Hc6KCwgebAa3rHAvV9FgVeiexSuwqYbe85PwNxV08=";
+    };
+    aarch64-darwin = {
+      url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-mac-aarch64.dmg";
+      hash = "sha256-fbhQ4Q0TyRySd3k9h7CutnreVJj29+XvX/RM1cDTRSg=";
+    };
+  };
+
+  cliSource = cliSources.${system} or (throw "Unsupported system for caido-cli: ${system}");
+  desktopSource =
+    desktopSources.${system} or (throw "Unsupported system for caido-desktop: ${system}");
+
   cli = fetchurl {
-    url = "https://caido.download/releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
-    hash = "sha256-gxB5GeJXTrPDGRXxKV3kdYQ0VgmmIeO8rggRPQlTDqw=";
+    url = cliSource.url;
+    hash = cliSource.hash;
   };
+
   desktop = fetchurl {
-    url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-linux-x86_64.AppImage";
-    hash = "sha256-ANCMHJTeH0UyJvCpslbxc0I3BbfPfR7kr4UISWeo2ec=";
+    url = desktopSource.url;
+    hash = desktopSource.hash;
   };
+
   appimageContents = appimageTools.extractType2 {
     inherit pname version;
     src = desktop;
   };
 
-  wrappedDesktop = appimageTools.wrapType2 {
-    src = desktop;
-    inherit pname version;
+  wrappedDesktop =
+    if isLinux then
+      appimageTools.wrapType2 {
+        src = desktop;
+        inherit pname version;
 
-    nativeBuildInputs = [ makeWrapper ];
+        nativeBuildInputs = [ makeWrapper ];
 
-    extraPkgs = pkgs: [ pkgs.libthai ];
+        extraPkgs = pkgs: [ pkgs.libthai ];
 
-    extraInstallCommands = ''
-      install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
-      install -m 444 -D ${appimageContents}/caido.png \
-        $out/share/icons/hicolor/512x512/apps/caido.png
-      wrapProgram $out/bin/caido \
-        --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    '';
-  };
+        extraInstallCommands = ''
+          install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
+          install -m 444 -D ${appimageContents}/caido.png \
+            $out/share/icons/hicolor/512x512/apps/caido.png
+          wrapProgram $out/bin/caido \
+            --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
+            --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+        '';
+      }
+    else if isDarwin then
+      stdenv.mkDerivation {
+        src = desktop;
+        inherit pname version;
 
-  wrappedCli = stdenv.mkDerivation {
-    src = cli;
-    inherit pname version;
+        nativeBuildInputs = [ _7zz ];
+        sourceRoot = ".";
 
-    nativeBuildInputs = [ autoPatchelfHook ];
+        unpackPhase = ''
+          runHook preUnpack
+          ${_7zz}/bin/7zz x $src
+          runHook postUnpack
+        '';
 
-    buildInputs = [ libgcc ];
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out/Applications
+          cp -r Caido.app $out/Applications/
+          mkdir -p $out/bin
+          ln -s $out/Applications/Caido.app/Contents/MacOS/Caido $out/bin/caido
+          runHook postInstall
+        '';
 
-    sourceRoot = ".";
+        meta = {
+          platforms = [
+            "x86_64-darwin"
+            "aarch64-darwin"
+          ];
+        };
+      }
+    else
+      throw "Desktop variant is not supported on ${stdenv.hostPlatform.system}";
 
-    installPhase = ''
-      runHook preInstall
-      install -m755 -D caido-cli $out/bin/caido-cli
-    '';
-  };
+  wrappedCli =
+    if isLinux then
+      stdenv.mkDerivation {
+        src = cli;
+        inherit pname version;
+
+        nativeBuildInputs = [ autoPatchelfHook ];
+        buildInputs = [ libgcc ];
+        sourceRoot = ".";
+
+        installPhase = ''
+          runHook preInstall
+          install -m755 -D caido-cli $out/bin/caido-cli
+          runHook postInstall
+        '';
+      }
+    else if isDarwin then
+      stdenv.mkDerivation {
+        src = cli;
+        inherit pname version;
+
+        nativeBuildInputs = [ unzip ];
+        sourceRoot = ".";
+
+        installPhase = ''
+          runHook preInstall
+          install -m755 -D caido-cli $out/bin/caido-cli
+          runHook postInstall
+        '';
+
+        meta = {
+          platforms = [
+            "x86_64-darwin"
+            "aarch64-darwin"
+          ];
+        };
+      }
+    else
+      throw "CLI variant is not supported on ${stdenv.hostPlatform.system}";
 
   meta = {
     description = "Lightweight web security auditing toolkit";
@@ -73,9 +183,13 @@ let
       d3vil0p3r
       blackzeshi
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
-
 in
 lib.checkListOfEnum "${pname}: appVariants" appVariantList appVariants (
   if appVariants == [ "desktop" ] then
