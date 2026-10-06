From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentaps: 0.4.0 -> 0.5.0
Date: Tue, 06 Oct 2026 08:30:10 +0000
Message-ID: <570807.patch.ece8040d139b@nixpkgs.nixlore.dev>
In-Reply-To: <570807@nixpkgs.nixlore.dev>
References: <570807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570807/commits/ece8040d139b42d4d97bfb0f6e6572522b5e8366
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ag/agentaps/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index 8bc3c1b79adf..36b5b5cd728a 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -5,19 +5,22 @@
   git,
   pkg-config,
   makeWrapper,
+  wrapGAppsHook4,
   versionCheckHook,
   fontconfig,
   freetype,
+  gtk4,
   libGL,
   libxcb,
   libxkbcommon,
+  qt6,
   vulkan-loader,
   wayland,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agentaps";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -25,22 +28,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "domenkozar";
     repo = "agentaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/DIcohzFT0Rm6alPhBnuvJuKh6lAHwDkZJ3jwUCyDZA=";
+    hash = "sha256-nPA3kRbWyWWUa8L/dVGXaHCQ9onKL0Loe5mxE+mIfQM=";
   };
 
-  cargoHash = "sha256-R2VPjxwElvLPbikwuxILwV7ShSOy3mJjqinaK8dNipk=";
+  cargoHash = "sha256-wg56HjRsGm0noQRD5hdHQkmbe56h3JHfZunuPzko66I=";
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
+    qt6.wrapQtAppsHook
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     fontconfig
     freetype
+    gtk4
     libGL
     libxcb
     libxkbcommon
+    qt6.qtbase
     vulkan-loader
     wayland
   ];
@@ -54,8 +61,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
   postFixup = ''
     wrapProgram "$out/bin/agentaps" \
+      "''${gappsWrapperArgs[@]}" \
+      "''${qtWrapperArgs[@]}" \
       --suffix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libGL
