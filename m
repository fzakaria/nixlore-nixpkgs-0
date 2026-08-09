From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 15:27:41 +0000
Message-ID: <550592.c5232281293@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#issuecomment-5232281293
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved the hook a little. Since Qt looks for iconutil in its icon generation, i made a small shim for it. Most of the packages should not need much patching anymore, for example kate & kcalc:

```patch
diff --git a/pkgs/kde/gear/kate/default.nix b/pkgs/kde/gear/kate/default.nix
index 622787ac3877..134d1cdea525 100644
--- a/pkgs/kde/gear/kate/default.nix
+++ b/pkgs/kde/gear/kate/default.nix
@@ -1,4 +1,12 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  lib,
+  stdenv,
+}:
 mkKdeDerivation {
   pname = "kate";
+
+  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "-DCMAKE_MACOSX_BUNDLE=ON" ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/kde/gear/kcalc/default.nix b/pkgs/kde/gear/kcalc/default.nix
index bf508790f250..3d1880250c5c 100644
--- a/pkgs/kde/gear/kcalc/default.nix
+++ b/pkgs/kde/gear/kcalc/default.nix
@@ -1,5 +1,7 @@
 {
   mkKdeDerivation,
+  lib,
+  stdenv,
   qt5compat,
   gmp,
   libmpc,
@@ -8,11 +10,19 @@
 mkKdeDerivation {
   pname = "kcalc";
 
+  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_MACOSX_BUNDLE=ON"
+    "-DMACOSX_BUNDLE_GUI_IDENTIFIER=org.kde.kcalc"
+    "-DMACOSX_BUNDLE_BUNDLE_NAME=KCalc"
+  ];
+
   extraBuildInputs = [
     qt5compat
     gmp
     libmpc
     mpfr
   ];
+
   meta.mainProgram = "kcalc";
+  meta.platforms = lib.platforms.unix;
 }
```
