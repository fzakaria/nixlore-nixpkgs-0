From: "Rafael Ieda" <60272+iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentyrian: add keenanweaver as maintainer
Date: Sun, 27 Sep 2026 15:20:00 +0000
Message-ID: <567536.patch.77814d90fc64@nixpkgs.nixlore.dev>
In-Reply-To: <567536@nixpkgs.nixlore.dev>
References: <567536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567536/commits/77814d90fc6488d8b2125d8a937c90c84707e225
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/op/opentyrian/package.nix | 37 ++++++++++++++++++++------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opentyrian/package.nix b/pkgs/by-name/op/opentyrian/package.nix
index 901c69edc650..5dccd7fd1f67 100644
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
@@ -31,27 +36,43 @@ stdenv.mkDerivation (finalAttrs: {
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
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = ''Open source port of the game "Tyrian"'';
-    mainProgram = "opentyrian";
     homepage = "https://github.com/opentyrian/opentyrian";
+    changelog = "https://github.com/opentyrian/opentyrian/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       AND [
         gpl2Plus # opentyrian
         unfree # First-party assets we bundle
       ];
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "opentyrian";
   };
 })
