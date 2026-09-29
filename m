From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentyrian: 2.1.20221123 -> 2.1.20260913, adopt
Date: Tue, 29 Sep 2026 20:59:47 +0000
Message-ID: <567536.r5358397519@nixpkgs.nixlore.dev>
In-Reply-To: <567536@nixpkgs.nixlore.dev>
References: <567536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567536#pullrequestreview-5358397519
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here's a diff of modernization/formatting changes. Also fixes the version being "2.1.???" in the bottom left corner of the main menu.

``` diff
diff --git a/pkgs/by-name/op/opentyrian/package.nix b/pkgs/by-name/op/opentyrian/package.nix
index 71eb0cea2..c3fdcac8a 100644
--- a/pkgs/by-name/op/opentyrian/package.nix
+++ b/pkgs/by-name/op/opentyrian/package.nix
@@ -2,17 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchzip,
   SDL2,
   SDL2_net,
-  pkg-config,
+  fetchzip,
   nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentyrian";
   version = "2.1.20260913";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "opentyrian";
     repo = "opentyrian";
@@ -26,26 +31,38 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     SDL2
     SDL2_net
   ];
 
-  enableParallelBuilding = true;
-
-  makeFlags = [ "prefix=${placeholder "out"}" ];
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "OPENTYRIAN_VERSION=${finalAttrs.src.tag}"
+  ];
 
   postInstall = ''
     mkdir -p $out/share/games/tyrian
-    cp -r $data/* $out/share/games/tyrian/
+    cp -r ${finalAttrs.data}/* $out/share/games/tyrian/
   '';
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enableParallelBuilding = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--help";
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = ''Open source port of the game "Tyrian"'';
-    mainProgram = "opentyrian";
     homepage = "https://github.com/opentyrian/opentyrian";
+    changelog = "https://github.com/opentyrian/opentyrian/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       AND [
@@ -56,5 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       iedame
       keenanweaver
     ];
+    platforms = lib.platforms.unix;
+    mainProgram = "opentyrian";
   };
 })

```
