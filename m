From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Fri, 10 Jul 2026 02:06:06 +0000
Message-ID: <540097.c4931305915@nixpkgs.nixlore.dev>
In-Reply-To: <540097@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#issuecomment-4931305915
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or a separate derivation that uses `mkDerivation` instead of `writeShellApplication`.

Here's my suggestion for that:
```diff
diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index 85e12a626778..e67fd84ea275 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -4,7 +4,9 @@
   dotnet-sdk,
   fetchFromGitHub,
   lib,
+  makeWrapper,
   nixosTests,
+  stdenvNoCC,
   writeShellApplication,
   _experimental-update-script-combinators,
   nix-update-script,
@@ -48,12 +50,24 @@ let
     '';
   };
 in
-writeShellApplication {
-  name = "ImmichFrame";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "immichframe";
+  inherit version;
 
-  text = ''
-    cd ${frontend}
-    exec ${lib.getExe api} "$@"
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${lib.getExe api} $out/bin/immichframe \
+      --chdir ${frontend}
+
+    runHook postInstall
   '';
 
   passthru = {
@@ -72,7 +86,8 @@ writeShellApplication {
     description = "Display your photos from Immich as a digital photo frame";
     homepage = "https://immichframe.dev";
     license = lib.licenses.gpl3Only;
+    mainProgram = "ImmichFrame";
     maintainers = with lib.maintainers; [ jfly ];
     platforms = lib.platforms.all;
   };
-}
+})
```
