From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crispy-doom: modernize
Date: Mon, 12 Oct 2026 12:55:58 +0000
Message-ID: <573185.patch.03321687bd92@nixpkgs.nixlore.dev>
In-Reply-To: <573185@nixpkgs.nixlore.dev>
References: <573185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573185/commits/03321687bd925b84a1e5fe417c79ea5940264140
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crispy-doom/package.nix | 34 +++++++++++++++++--------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
index f7804982f5ff..6d84b25f5bbb 100644
--- a/pkgs/by-name/cr/crispy-doom/package.nix
+++ b/pkgs/by-name/cr/crispy-doom/package.nix
@@ -2,14 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  SDL2,
+  SDL2_mixer,
+  SDL2_net,
   autoreconfHook,
   libpng,
   libsamplerate,
+  nix-update-script,
   pkg-config,
   python3,
-  SDL2,
-  SDL2_mixer,
-  SDL2_net,
+  versionCheckHook,
   zlib,
 
   enableTruecolor ? false,
@@ -19,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "crispy-doom";
   version = "7.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "crispy-doom";
@@ -27,11 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    for script in $(grep -lr '^#!/usr/bin/env python3$'); do patchShebangs $script; done
+    patchShebangs --build man data textscreen/fonts
   '';
 
-  configureFlags = lib.optionals enableTruecolor [ "--enable-truecolor" ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -48,23 +51,32 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   enableParallelBuilding = true;
+  configureFlags = lib.optionals enableTruecolor [ "--enable-truecolor" ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
 
-  strictDeps = true;
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "crispy-doom-(.*)"
+    ];
+  };
 
   meta = {
-    homepage = "https://fabiangreffrath.github.io/crispy-homepage";
-    changelog = "https://github.com/fabiangreffrath/crispy-doom/releases/tag/crispy-doom-${finalAttrs.version}";
     description = "Limit-removing enhanced-resolution Doom source port based on Chocolate Doom";
     longDescription = ''
       Crispy Doom is a limit-removing enhanced-resolution Doom source port based on Chocolate Doom.
       Its name means that 640x400 looks \"crisp\" and is also a slight reference to its origin.
     '';
-    mainProgram = "crispy-doom";
+    homepage = "https://fabiangreffrath.github.io/crispy-homepage";
+    changelog = "https://github.com/fabiangreffrath/crispy-doom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Gliczy
       keenanweaver
     ];
+    platforms = lib.platforms.unix;
+    mainProgram = "crispy-doom";
   };
 })
