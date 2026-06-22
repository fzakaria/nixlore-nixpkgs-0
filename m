From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netbird: 0.74.3 -> 0.75.0
Date: Mon, 22 Jun 2026 11:29:05 +0000
Message-ID: <534220.patch.bbe5f38b9a9c@nixpkgs.nixlore.dev>
In-Reply-To: <534220@nixpkgs.nixlore.dev>
References: <534220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534220/commits/bbe5f38b9a9c319ab13d0e568feba4fd22d0e8b3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix |  2 +-
 pkgs/by-name/ne/netbird/package.nix           | 79 +++++++++++++------
 2 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index c96be69162cf..baba9801ecd5 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -341,7 +341,7 @@ in
                             "$out/share/applications/${mkBin "netbird"}.desktop" \
                           --replace-fail 'Name=Netbird' "Name=NetBird @ ${client.service.name}" \
                           --replace-fail 'Icon=netbird' "Icon=${cfg.ui.package}/share/icons/hicolor/256x256/apps/netbird.png" \
-                          --replace-fail 'Exec=netbird-ui' "Exec=${mkBin "netbird-ui"}"
+                          --replace-fail 'netbird-ui' "${mkBin "netbird-ui"}"
                       '')
                     ];
                   };
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 5c3638e6d70f..3f71fd54bfa5 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -6,12 +6,12 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  pkg-config,
-  gtk3,
-  libayatana-appindicator,
-  libx11,
-  libxcursor,
-  libxxf86vm,
+  wails3,
+  imagemagick,
+  fetchPnpmDeps,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_11,
   versionCheckHook,
   netbird-management,
   netbird-proxy,
@@ -73,39 +73,69 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
-  version = "0.74.3";
+  version = "0.75.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JXmtoHe0CwO1nKOPi82+cxhJ3tf3XZUCpDstk8U6s94=";
+    hash = "sha256-1nFpeOWkWZIajjQU1jlSjQoxq+lyvR+rlsAxSV0vJZc=";
   };
 
   overrideModAttrs = final: prev: {
     # override output name so that we don't download the same modules every time
     # for every component of the monorepo
     name = "netbird-${finalAttrs.version}-go-modules";
-  };
 
-  vendorHash = "sha256-5dZu6lmfwaUHusAlFS1qqorFbpa4anCUQDtg4Tv5mxw=";
+    # don't call pnpm when building modules
+    dontPnpmConfigure = true;
+    preBuild = null;
+  };
 
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optional (componentName == "ui") pkg-config;
+  proxyVendor = true;
+  vendorHash = "sha256-KVGCV89qGHrg2GQVw6MnftQswbdihcqozptjf5vs5BA=";
 
-  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux && componentName == "ui") [
-    gtk3
-    libayatana-appindicator
-    libx11
-    libxcursor
-    libxxf86vm
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals (componentName == "ui") [
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+    wails3
+    # to convert the icons
+    imagemagick
   ];
 
+  pnpmRoot = "client/ui/frontend";
+
+  pnpmDeps = fetchPnpmDeps {
+    pname = "netbird";
+    inherit (finalAttrs)
+      version
+      src
+      ;
+
+    sourceRoot = "${finalAttrs.src.name}/client/ui/frontend";
+
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-T4E4GJgsoMZnLokJRuDm1L43OrYF99PLF4x/4HRIB4E=";
+  };
+
+  preBuild = lib.optionalString (componentName == "ui") ''
+    pushd client/ui/frontend
+    pnpm run bindings
+    pnpm build
+    popd
+  '';
+
   subPackages = [ component.module ];
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/netbirdio/netbird/version.version=v${finalAttrs.version}"
+    "-X github.com/netbirdio/netbird/version.version=${finalAttrs.version}"
     "-X main.builtBy=nix"
   ];
 
@@ -116,7 +146,7 @@ buildGoModule (finalAttrs: {
     # make it compatible with systemd's RuntimeDirectory
     substituteInPlace client/cmd/root.go \
       --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
-    substituteInPlace client/ui/client_ui.go \
+    substituteInPlace client/ui/grpc.go \
       --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
   '';
 
@@ -138,11 +168,16 @@ buildGoModule (finalAttrs: {
         ''
     # assemble & adjust netbird.desktop files for the GUI
     + lib.optionalString (stdenv.hostPlatform.isLinux && componentName == "ui") ''
-      install -Dm644 "$src/client/ui/assets/netbird-systemtray-connected.png" "$out/share/icons/hicolor/256x256/apps/netbird.png"
-      install -Dm644 "$src/client/ui/build/netbird.desktop" "$out/share/applications/netbird.desktop"
+      install -Dm644 $src/client/ui/build/linux/netbird.desktop $out/share/applications/netbird.desktop
+
+      for RES in 16 24 32 48 64 128 256 512 1024
+      do
+        mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+        convert $src/client/ui/build/appicon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/netbird.png
+      done
 
       substituteInPlace $out/share/applications/netbird.desktop \
-        --replace-fail "Exec=/usr/bin/netbird-ui" "Exec=${component.binaryName}"
+        --replace-fail "/usr/bin/netbird-ui" "${component.binaryName}"
     '';
 
   nativeInstallCheckInputs = lib.lists.optionals (component ? versionCheckProgramArg) [
