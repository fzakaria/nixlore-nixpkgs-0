From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambu-studio: fix missing web device_page
Date: Sun, 15 Nov 2026 12:12:42 +0000
Message-ID: <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
In-Reply-To: <588571@nixpkgs.nixlore.dev>
References: <588571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588571/commits/4f98870f9b03ceb6bc408eed63be000a7075eb71
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 83bd5fcbc75b..3d0e4bc94585 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -2,6 +2,10 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
   cmake,
   ninja,
   pkg-config,
@@ -232,8 +236,51 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
     mv $out/README.md $out/share/BambuStudio/README.md
+
+    mkdir -p $out/share/BambuStudio/web/device_page
+    cp -r --no-preserve=mode ${finalAttrs.passthru.device_page}/dist $out/share/BambuStudio/web/device_page/dist
   '';
 
+  passthru = {
+    device_page = stdenv.mkDerivation (finalAttrs': {
+      pname = "bambu-studio-device-page";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";
+
+      nativeBuildInputs = [
+        nodejs
+        pnpm_10
+        pnpmConfigHook
+      ];
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs')
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        pnpm = pnpm_10;
+        fetcherVersion = 5;
+        hash = "sha256-zV88mxayrMvkfa7eGXEaCWlRvhsbfWyQXVN3CZXddhI=";
+      };
+
+      buildPhase = ''
+        runHook preBuild
+        pnpm run build
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/dist
+        cp -r dist/* $out/dist/
+        runHook postInstall
+      '';
+    });
+  };
+
   meta = {
     description = "PC Software for BambuLab's 3D printers";
     homepage = "https://github.com/bambulab/BambuStudio";
