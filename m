From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Tue, 20 Oct 2026 20:04:46 +0000
Message-ID: <531687.r5590787174@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#pullrequestreview-5590787174
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

thanks a lot! i hit the exact issue mentioned here https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6230347956

btw i think lndir libxcrypt-legacy libglvnd can be dropped

i have:


```diff
diff --git i/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix w/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 2f37a5fd0e5a..08c3b7c79d87 100644
--- i/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ w/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -709,7 +709,7 @@ let
           mozc = super.mozc.overrideAttrs (attrs: {
             postPatch = attrs.postPatch or "" + ''
               substituteInPlace src/unix/emacs/mozc.el \
-                --replace '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
+                --replace-fail '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
             '';
           });

diff --git i/pkgs/by-name/em/emacs-mozc/package.nix w/pkgs/by-name/em/emacs-mozc/package.nix
index bef24fc64fdc..f1f4866ea806 100644
--- i/pkgs/by-name/em/emacs-mozc/package.nix
+++ w/pkgs/by-name/em/emacs-mozc/package.nix
@@ -2,11 +2,9 @@
   lib,
   pkg-config,
   python3,
-  libxcrypt-legacy,
   glib,
   stdenv,
   writableTmpDirAsHomeHook,
-  lndir,
   mozc,
 }:
 let
@@ -22,7 +20,6 @@ let

   nativeBuildInputs = [
     bazel
-    lndir
     pkg-config
     python3
     writableTmpDirAsHomeHook
@@ -30,7 +27,6 @@ let

   buildInputs = [
     glib
-    libxcrypt-legacy
   ];

   includePath = lib.makeIncludePath buildInputs;
diff --git i/pkgs/by-name/fc/fcitx5-mozc/package.nix w/pkgs/by-name/fc/fcitx5-mozc/package.nix
index cac98549bdb5..cd5aaec8673b 100644
--- i/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ w/pkgs/by-name/fc/fcitx5-mozc/package.nix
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
diff --git i/pkgs/by-name/ib/ibus-mozc/package.nix w/pkgs/by-name/ib/ibus-mozc/package.nix
index 67d1d451aada..3707ae77a4b5 100644
--- i/pkgs/by-name/ib/ibus-mozc/package.nix
+++ w/pkgs/by-name/ib/ibus-mozc/package.nix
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

diff --git i/pkgs/by-name/mo/mozc/package.nix w/pkgs/by-name/mo/mozc/package.nix
index ec4c659526de..7c4deac64e69 100644
--- i/pkgs/by-name/mo/mozc/package.nix
+++ w/pkgs/by-name/mo/mozc/package.nix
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
