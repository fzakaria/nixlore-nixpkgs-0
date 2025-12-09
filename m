From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: 72 -> 73
Date: Tue, 09 Dec 2025 14:20:36 +0000
Message-ID: <464652.c3632509322@nixpkgs.nixlore.dev>
In-Reply-To: <464652@nixpkgs.nixlore.dev>
References: <464652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464652#issuecomment-3632509322
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update vapoursynth-editor to see if that would fix the build error, it does but then the build fails for an unrelated issue: https://github.com/YomikoR/VapourSynth-Editor/issues/64. Considering there is no maintainer and the project hasn't been updated for more than an year, I will let it break.

Here's what I have I tried so far, if anyone is interested in picking this up:
```patch
diff --git a/pkgs/by-name/va/vapoursynth/editor.nix b/pkgs/by-name/va/vapoursynth-editor/package.nix
similarity index 85%
rename from pkgs/by-name/va/vapoursynth/editor.nix
rename to pkgs/by-name/va/vapoursynth-editor/package.nix
index 816250d63826..c015786b91ef 100644
--- a/pkgs/by-name/va/vapoursynth/editor.nix
+++ b/pkgs/by-name/va/vapoursynth-editor/package.nix
@@ -1,27 +1,24 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   fetchFromGitHub,
   makeWrapper,
   runCommand,
   python3,
   vapoursynth,
-  qmake,
-  qtbase,
-  qtwebsockets,
+  qt6Packages,
 }:
 
 let
-  unwrapped = mkDerivation rec {
+  unwrapped = stdenv.mkDerivation rec {
     pname = "vapoursynth-editor";
-    version = "R19-mod-4";
+    version = "R19-mod-6.8";
 
     src = fetchFromGitHub {
       owner = "YomikoR";
       repo = "vapoursynth-editor";
-      rev = lib.toLower version;
-      hash = "sha256-+/9j9DJDGXbuTvE8ZXIu6wjcof39SyatS36Q6y9hLPg=";
+      rev = version;
+      hash = "sha256-eSdyhKRNsZeSRqkn5SzbB5YRuKehgCJD03PYiD5zQ/Y=";
     };
 
     postPatch = ''
@@ -29,11 +26,15 @@ let
         --replace-fail "TARGET = vsedit-32bit" "TARGET = vsedit"
     '';
 
-    nativeBuildInputs = [ qmake ];
+    nativeBuildInputs = [
+      qt6Packages.qmake
+      qt6Packages.wrapQtAppsHook
+    ];
     buildInputs = [
-      qtbase
+      qt6Packages.qtbase
+      qt6Packages.qtwebsockets
+      qt6Packages.qt5compat
       vapoursynth
-      qtwebsockets
     ];
 
     dontWrapQtApps = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22ae8800e998..3312db48a222 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7020,8 +7020,6 @@ with pkgs;
     stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
   };
 
-  vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
-
   enchant2 = callPackage ../development/libraries/enchant/2.x.nix { };
   enchant = enchant2;
 
```
