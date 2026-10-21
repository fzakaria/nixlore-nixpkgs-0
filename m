From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Wed, 21 Oct 2026 01:59:34 +0000
Message-ID: <531687.c6306134428@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6306134428
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd Thanks for the review! I've applied the suggestions.
I also checked the remaining inputs and removed unused `glib` and `pkg-config` dependencies from `emacs-mozc`, along with its now-unnecessary include/library-path setup.

I also rebased the commits to fix the release notes merge conflict.

Diffs
`pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix`
```diff
diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 2f37a5fd0e5a..08c3b7c79d87 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -709,7 +709,7 @@ let
           mozc = super.mozc.overrideAttrs (attrs: {
             postPatch = attrs.postPatch or "" + ''
               substituteInPlace src/unix/emacs/mozc.el \
-                --replace '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
+                --replace-fail '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
             '';
           });
```
`pkgs/by-name/em/emacs-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/em/emacs-mozc/package.nix b/pkgs/by-name/em/emacs-mozc/package.nix
index bef24fc64fdc..c930100f9bdb 100644
--- a/pkgs/by-name/em/emacs-mozc/package.nix
+++ b/pkgs/by-name/em/emacs-mozc/package.nix
@@ -1,12 +1,8 @@
 {
   lib,
-  pkg-config,
   python3,
-  libxcrypt-legacy,
-  glib,
   stdenv,
   writableTmpDirAsHomeHook,
-  lndir,
   mozc,
 }:
 let
@@ -22,24 +18,11 @@ let
 
   nativeBuildInputs = [
     bazel
-    lndir
-    pkg-config
     python3
     writableTmpDirAsHomeHook
   ];
 
-  buildInputs = [
-    glib
-    libxcrypt-legacy
-  ];
-
-  includePath = lib.makeIncludePath buildInputs;
-  libraryPath = lib.makeLibraryPath buildInputs;
-
   bazelArgs = bazelCommonArgs ++ [
-    "--action_env=C_INCLUDE_PATH=${includePath}"
-    "--action_env=CPLUS_INCLUDE_PATH=${includePath}"
-    "--action_env=LIBRARY_PATH=${libraryPath}"
     "unix/emacs:mozc_emacs_helper"
   ];
 in
@@ -49,7 +32,6 @@ stdenv.mkDerivation {
     version
     src
     nativeBuildInputs
-    buildInputs
     ;
 
   strictDeps = true;
```
`pkgs/by-name/fc/fcitx5-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index cac98549bdb5..cd5aaec8673b 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -1,5 +1,4 @@
 {
-  bazel_9,
   fcitx5,
   fetchFromGitHub,
   gettext,
@@ -10,14 +9,11 @@
   python3,
   stdenv,
   unzip,
-  libglvnd,
-  libxcrypt-legacy,
   writableTmpDirAsHomeHook,
-  lndir,
 }:
 
 let
-  bazel = bazel_9;
+  inherit (mozc) bazel;
 
   pname = "fcitx5-mozc";
   version = "3.35.6354";
@@ -33,7 +29,6 @@ let
   nativeBuildInputs = [
     bazel
     gettext
-    lndir
     pkg-config
     python3
     unzip
@@ -42,8 +37,6 @@ let
 
   buildInputs = [
     fcitx5
-    libglvnd
-    libxcrypt-legacy
   ];
 
   includePath = lib.makeIncludePath buildInputs;
```
`pkgs/by-name/ib/ibus-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/ib/ibus-mozc/package.nix b/pkgs/by-name/ib/ibus-mozc/package.nix
index 67d1d451aada..3707ae77a4b5 100644
--- a/pkgs/by-name/ib/ibus-mozc/package.nix
+++ b/pkgs/by-name/ib/ibus-mozc/package.nix
@@ -6,11 +6,9 @@
   unzip,
   python3,
   libglvnd,
-  libxcrypt-legacy,
   glib,
   stdenv,
   writableTmpDirAsHomeHook,
-  lndir,
   makeDesktopItem,
   copyDesktopItems,
   mozc,
@@ -29,7 +27,6 @@ let
   nativeBuildInputs = [
     bazel
     copyDesktopItems
-    lndir
     pkg-config
     python3
     qt6.wrapQtAppsHook
@@ -41,7 +38,6 @@ let
     glib
     ibus
     libglvnd
-    libxcrypt-legacy
     qt6.qtbase
   ];
```
`pkgs/by-name/mo/mozc/package.nix`
```diff
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index ec4c659526de..7c4deac64e69 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -9,10 +9,8 @@
   xdg-utils,
   python3,
   libglvnd,
-  libxcrypt-legacy,
   stdenv,
   writableTmpDirAsHomeHook,
-  lndir,
 
   dictionaries ? [ ],
   merge-ut-dictionaries,
@@ -35,7 +33,6 @@ let
 
   nativeBuildInputs = [
     bazel
-    lndir
     pkg-config
     python3
     qt6.wrapQtAppsHook
@@ -44,7 +41,6 @@ let
 
   buildInputs = [
     libglvnd
-    libxcrypt-legacy
     qt6.qtbase
   ];
```
