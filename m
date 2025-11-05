From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 07:59:44 +0000
Message-ID: <458083.c3489823479@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3489823479
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edited: I rebased this pr.
```
git diff aee6356 7bdad8fb986e pkgs/by-name/tu/tuxguitar/
diff --git a/pkgs/by-name/tu/tuxguitar/fix-lv2-include.patch b/pkgs/by-name/tu/tuxguitar/fix-include.patch
similarity index 100%
rename from pkgs/by-name/tu/tuxguitar/fix-lv2-include.patch
rename to pkgs/by-name/tu/tuxguitar/fix-include.patch
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 6bf85ca203a4..9dcee4e4ca02 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -36,9 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./fix-lv2-include.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./fix-include.patch
     ./fix-audiounit-makefile.patch
   ];
 
@@ -82,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  dontWrapGApps = stdenv.hostPlatform.isLinux;
+  dontWrapGApps = true;
 
   buildPhase = ''
     runHook preBuild
@@ -198,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
       name = "${finalAttrs.finalPackage.pname}-${finalAttrs.finalPackage.version}-maven-deps";
       inherit (finalAttrs.finalPackage) src;
       patches = [
-        ./fix-lv2-include.patch
+        ./fix-include.patch
       ];
       nativeBuildInputs = [
         maven
```
