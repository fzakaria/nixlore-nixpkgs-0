From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] haskellPackages.svgcairo: vendor patches of opened pr
Date: Fri, 02 Jan 2026 22:16:01 +0000
Message-ID: <476389.patch.4cd6ec463aa4@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/4cd6ec463aa482bec3a0b3ad4ff99855e6413185
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 10 +----
 .../svgcairo-fix-librsvg-2.51.0-greater.patch | 35 +++++++++++++++++
 ...o-update-cpp-option-to-fix-the-build.patch | 39 +++++++++++++++++++
 3 files changed, 76 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/svgcairo-fix-librsvg-2.51.0-greater.patch
 create mode 100644 pkgs/development/haskell-modules/patches/svgcairo-update-cpp-option-to-fix-the-build.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 50fc79dcc066..03fc097308f1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1727,15 +1727,9 @@ with haskellLib;
   svgcairo = overrideCabal (drv: {
     patches = drv.patches or [ ] ++ [
       # Remove when https://github.com/gtk2hs/svgcairo/pull/12 goes in.
-      (fetchpatch {
-        url = "https://github.com/gtk2hs/svgcairo/commit/348c60b99c284557a522baaf47db69322a0a8b67.patch";
-        sha256 = "0akhq6klmykvqd5wsbdfnnl309f80ds19zgq06sh1mmggi54dnf3";
-      })
+      ./patches/svgcairo-update-cpp-option-to-fix-the-build.patch
       # Remove when https://github.com/gtk2hs/svgcairo/pull/13 goes in.
-      (fetchpatch {
-        url = "https://github.com/dalpd/svgcairo/commit/d1e0d7ae04c1edca83d5b782e464524cdda6ae85.patch";
-        sha256 = "1pq9ld9z67zsxj8vqjf82qwckcp69lvvnrjb7wsyb5jc6jaj3q0a";
-      })
+      ./patches/svgcairo-fix-librsvg-2.51.0-greater.patch
     ];
     editedCabalFile = null;
     revision = null;
diff --git a/pkgs/development/haskell-modules/patches/svgcairo-fix-librsvg-2.51.0-greater.patch b/pkgs/development/haskell-modules/patches/svgcairo-fix-librsvg-2.51.0-greater.patch
new file mode 100644
index 000000000000..f96e4d3d19a1
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/svgcairo-fix-librsvg-2.51.0-greater.patch
@@ -0,0 +1,35 @@
+From d1e0d7ae04c1edca83d5b782e464524cdda6ae85 Mon Sep 17 00:00:00 2001
+From: Deniz Alp <denizalpd@ogr.iu.edu.tr>
+Date: Wed, 13 Oct 2021 23:40:38 +0300
+Subject: [PATCH] Update svgcairo to work with librsvg version 2.51.0 and
+ greater
+
+librsvg in nixpkgs was updated to version 2.52.0 recently which broke the
+svgcairo build because one of the headers is renamed in version 2.51.0.
+
+This bumps the lower boundry for librsvg and updates the header's path.
+---
+ svgcairo.cabal | 2 +-
+ svgcairo.h     | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/svgcairo.cabal b/svgcairo.cabal
+index 9eac4bb9..357dfb4c 100644
+--- a/svgcairo.cabal
++++ b/svgcairo.cabal
+@@ -49,4 +49,4 @@ Library
+ 
+         Include-dirs: .
+         x-c2hs-Header:  svgcairo.h
+-        pkgconfig-depends: librsvg-2.0 >= 2.16.0
++        pkgconfig-depends: librsvg-2.0 >= 2.51.0
+diff --git a/svgcairo.h b/svgcairo.h
+index 22f0ce7e..9f9d7531 100644
+--- a/svgcairo.h
++++ b/svgcairo.h
+@@ -3,4 +3,4 @@
+ #endif
+ #include <librsvg/rsvg.h>
+ #include <librsvg/rsvg-cairo.h>
+-#include <librsvg/librsvg-features.h>
++#include <librsvg/rsvg-features.h>
diff --git a/pkgs/development/haskell-modules/patches/svgcairo-update-cpp-option-to-fix-the-build.patch b/pkgs/development/haskell-modules/patches/svgcairo-update-cpp-option-to-fix-the-build.patch
new file mode 100644
index 000000000000..3694f897e336
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/svgcairo-update-cpp-option-to-fix-the-build.patch
@@ -0,0 +1,39 @@
+From 348c60b99c284557a522baaf47db69322a0a8b67 Mon Sep 17 00:00:00 2001
+From: Deniz Alp <denizalpd@ogr.iu.edu.tr>
+Date: Fri, 22 Oct 2021 09:03:37 +0300
+Subject: [PATCH] Update cpp-options to fix the build
+
+This builds on
+https://github.com/gtk2hs/svgcairo/pull/10/commits/df6c6172b52ecbd32007529d86ba9913ba001306.
+Patching svgcairo on nixpkgs with this commit fixed the linux build but removing
+one of the flags broke it for darwin.
+
+This adds a conditional for darwin and adds the `-D__attribute__(A)=` flag back.
+---
+ svgcairo.cabal | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/svgcairo.cabal b/svgcairo.cabal
+index 9eac4bb9..fd55376e 100644
+--- a/svgcairo.cabal
++++ b/svgcairo.cabal
+@@ -32,7 +32,7 @@ Source-Repository head
+ 
+ custom-setup
+   setup-depends: base >= 4.6,
+-                 Cabal >= 1.24 && < 3.1,
++                 Cabal >= 1.24 && < 3.3,
+                  gtk2hs-buildtools >= 0.13.2.0 && < 0.14
+ 
+ Library
+@@ -40,7 +40,9 @@ Library
+                         glib  >=0.13.0.0 && <0.14,
+                         cairo >=0.13.0.0 && <0.14
+ 
+-        cpp-options:    -U__BLOCKS__ -D__attribute__(A)= -D_Nullable= -D_Nonnull=
++        cpp-options:    -DGLIB_DISABLE_DEPRECATION_WARNINGS -D_Nullable= -D_Nonnull= -D_Noreturn=
++        if os(darwin)
++          cpp-options:    -DGLIB_DISABLE_DEPRECATION_WARNINGS -D__attribute__(A)= -D_Nullable= -D_Nonnull= -D_Noreturn=
+         exposed-modules:
+           Graphics.Rendering.Cairo.SVG
+ 
