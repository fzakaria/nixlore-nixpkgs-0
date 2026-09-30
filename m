From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentyrian2000: init at 2000.20250408
Date: Wed, 30 Sep 2026 00:02:24 +0000
Message-ID: <567565.r5359942073@nixpkgs.nixlore.dev>
In-Reply-To: <567565@nixpkgs.nixlore.dev>
References: <567565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567565#pullrequestreview-5359942073
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Like the other one, here's a modernized patch:

``` diff
diff --git a/pkgs/by-name/op/opentyrian2000/package.nix b/pkgs/by-name/op/opentyrian2000/package.nix
index 1a62a513c..5252989b2 100644
--- a/pkgs/by-name/op/opentyrian2000/package.nix
+++ b/pkgs/by-name/op/opentyrian2000/package.nix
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
   pname = "opentyrian2000";
   version = "2000.20250408";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "KScl";
     repo = "opentyrian2000";
@@ -26,34 +31,50 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     SDL2
     SDL2_net
   ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
-  enableParallelBuilding = true;
-
-  makeFlags = [ "prefix=${placeholder "out"}" ];
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "OPENTYRIAN_VERSION=${finalAttrs.src.tag}"
+  ];
 
   postInstall = ''
     mkdir -p $out/share/games/opentyrian2000
-    cp -r $data/* $out/share/games/opentyrian2000/
+    cp -r ${finalAttrs.data}/* $out/share/games/opentyrian2000/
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
     description = ''Open source port of the game "Tyrian 2000"'';
     homepage = "https://github.com/KScl/opentyrian2000";
-    mainProgram = "opentyrian2000";
+    changelog = "https://github.com/KScl/opentyrian2000/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus # opentyrian2000
+        unfree # First-party assets we bundle
+      ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = with lib.licenses; [
-      gpl2Plus
-      unfree
-    ]; # freeware data assets
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "opentyrian2000";
   };
 })
```
