From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sat, 24 Jan 2026 23:23:09 +0000
Message-ID: <483493.c3795690614@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3795690614
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the following fonts (build properly):

  apl2741-unicode```patch
diff --git a/pkgs/by-name/ap/apl2741-unicode/package.nix b/pkgs/by-name/ap/apl2741-unicode/package.nix
index de232f9fd2fe..aa94a97d94d7 100644
--- a/pkgs/by-name/ap/apl2741-unicode/package.nix
+++ b/pkgs/by-name/ap/apl2741-unicode/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
+mkFont {
   pname = "apl2741-unicode";
   version = "0-unstable-2022-11-10";
 
@@ -15,17 +15,6 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-/sAO+HL3zGMJZ+5SFHnkHxxevG0nJ7wo1yLTlHqYPkQ=";
   };
 
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/truetype *.ttf
-
-    runHook postInstall
-  '';
-
   meta = {
     description = "APL font based on Adrian Smith's IBM Selectric APL2741 golf-ball font";
     license = lib.licenses.unlicense;
```
  apl386```patch
diff --git a/pkgs/by-name/ap/apl386/package.nix b/pkgs/by-name/ap/apl386/package.nix
index 2461cb8ce26d..4bfdf14d6d4b 100644
--- a/pkgs/by-name/ap/apl386/package.nix
+++ b/pkgs/by-name/ap/apl386/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
+mkFont {
   pname = "apl386";
   version = "0-unstable-2025-03-11";
 
@@ -15,14 +15,6 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-5aiydx8TyJG0H0F261Xg5fGWBbAIZCtVHgWs7B6+83w=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/fonts/truetype *.ttf
-
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://abrudz.github.io/APL386/";
     description = "APL385 Unicode font evolved";
```
  b612```patch
diff --git a/pkgs/by-name/b6/b612/package.nix b/pkgs/by-name/b6/b612/package.nix
index 43a811cdd23a..d86d47b62339 100644
--- a/pkgs/by-name/b6/b612/package.nix
+++ b/pkgs/by-name/b6/b612/package.nix
@@ -1,29 +1,20 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+mkFont (finalAttrs: {
   pname = "b612";
   version = "1.008";
 
   src = fetchFromGitHub {
     owner = "polarsys";
     repo = "b612";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-uyBC8UNOwztCHXhR9XZuWDwrty0eClbo0E+gI1PmjEg=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    mv fonts/ttf/*.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://b612-font.com/";
     description = "Highly legible font family for use on aircraft cockpit screens";
@@ -49,4 +40,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [ sternenseemann ];
     platforms = lib.platforms.all;
   };
-}
+})
```
  bqn386```patch
diff --git a/pkgs/by-name/bq/bqn386/package.nix b/pkgs/by-name/bq/bqn386/package.nix
index 7e365923a755..fb560595f55c 100644
--- a/pkgs/by-name/bq/bqn386/package.nix
+++ b/pkgs/by-name/bq/bqn386/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
+mkFont {
   pname = "bqn386";
   version = "0-unstable-2025-03-23";
 
@@ -15,19 +15,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-7GW4W08d5sB9EIlPPTol29nWA64pPF+8PvrugrRkXtA=";
   };
 
-  outputs = [
-    "out"
-    "woff2"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/fonts/truetype *.ttf
-    install -Dm444 -t $woff2/share/fonts/woff2 *.woff2
-
-    runHook postInstall
-  '';
+  installWebfonts = true;
 
   meta = {
     description = "APL and BQN font extending on APL386";
```
