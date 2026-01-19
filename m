From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: emacs-plus as a separate variant
Date: Mon, 19 Jan 2026 07:17:36 +0000
Message-ID: <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
In-Reply-To: <481563@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563/commits/cad46f4fa36600f0b54c45fcf2670ac0da6fe689
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/default.nix   | 16 +--
 .../applications/editors/emacs/make-emacs.nix | 20 ----
 pkgs/applications/editors/emacs/sources.nix   | 98 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 88 insertions(+), 48 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 295579c7c085..dfb4c53074ae 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -1,4 +1,8 @@
-{ lib, pkgs }:
+{
+  callPackage,
+  lib,
+  pkgs,
+}:
 
 lib.makeScope pkgs.newScope (
   self:
@@ -9,13 +13,7 @@ lib.makeScope pkgs.newScope (
     };
   in
   {
-    sources = import ./sources.nix {
-      inherit lib;
-      inherit (pkgs)
-        fetchFromGitHub
-        fetchzip
-        ;
-    };
+    sources = callPackage ./sources.nix { };
 
     emacs30 = callPackage (self.sources.emacs30) inheritedArgs;
 
@@ -37,5 +35,7 @@ lib.makeScope pkgs.newScope (
         srcRepo = true;
       }
     );
+
+    emacs30-plus = callPackage (self.sources.emacs30-plus) inheritedArgs;
   }
 )
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 08e56926ca2f..52fa5f2a87fa 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -19,7 +19,6 @@
   dbus,
   emacsPackagesFor,
   fetchpatch,
-  fetchFromGitHub,
   gettext,
   giflib,
   glib-networking,
@@ -74,8 +73,6 @@
   withCairo ? withX,
   withCsrc ? true,
   withDbus ? stdenv.hostPlatform.isLinux,
-  # https://github.com/d12frosted/homebrew-emacs-plus
-  withEmacsPlus ? false,
   # https://github.com/emacs-mirror/emacs/blob/emacs-30.2/etc/NEWS#L52-L56
   withGcMarkTrace ? false,
   withGTK3 ? withPgtk && !noGui,
@@ -128,7 +125,6 @@ assert (withGTK3 && !withNS && variant != "macport") -> withX || withPgtk;
 assert noGui -> !(withX || withGTK3 || withNS || variant == "macport");
 assert withAcl -> stdenv.hostPlatform.isLinux;
 assert withAlsaLib -> stdenv.hostPlatform.isLinux;
-assert withEmacsPlus -> (stdenv.hostPlatform.isDarwin && variant != "macport");
 assert withGpm -> stdenv.hostPlatform.isLinux;
 assert withImageMagick -> (withX || withNS);
 assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
@@ -144,12 +140,6 @@ let
   ++ lib.optionals (stdenv.cc ? cc.lib.libgcc) [
     "${lib.getLib stdenv.cc.cc.lib.libgcc}/lib"
   ];
-  emacsPlus = fetchFromGitHub {
-    owner = "d12frosted";
-    repo = "homebrew-emacs-plus";
-    rev = "ffd7b5d2be09476a5c790ae2723de3a3e049401a";
-    hash = "sha256-82jRHHGCD0GLCBrvo1R3F5MEfA+G4ia9gMn4dy8h1Ec=";
-  };
 
   withWebkitgtk = withXwidgets && stdenv.hostPlatform.isLinux;
 in
@@ -172,16 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit src;
 
-  prePatch =
-    let
-      emacsPlusPatches = "${emacsPlus}/patches/emacs-${lib.versions.major finalAttrs.version}";
-    in
-    lib.optionalString withEmacsPlus ''
-      for f in ${emacsPlusPatches}/*; do
-        appendToVar patches "$f"
-      done
-    '';
-
   patches =
     patches fetchpatch
     ++ lib.optionals withNativeCompilation [
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 468ea813ee42..34a16b1067f2 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -1,4 +1,5 @@
 {
+  applyPatches,
   lib,
   fetchFromGitHub,
   fetchzip,
@@ -24,13 +25,14 @@ let
         ;
 
       src =
+        let
+          mainline = fetchzip {
+            url = "mirror://gnu/emacs/${rev}.tar.xz";
+            inherit hash;
+          };
+        in
         {
-          "mainline" = (
-            fetchzip {
-              url = "mirror://gnu/emacs/${rev}.tar.xz";
-              inherit hash;
-            }
-          );
+          inherit mainline;
           "macport" = (
             fetchFromGitHub {
               owner = "jdtsmith";
@@ -38,6 +40,32 @@ let
               inherit rev hash;
             }
           );
+          "plus" = applyPatches {
+            src = mainline;
+            patches =
+              let
+                emacsPlus = fetchFromGitHub {
+                  owner = "d12frosted";
+                  repo = "homebrew-emacs-plus";
+                  rev = "19b50cd8dfb967b0c56dd5c73092ad2d72a795f1";
+                  hash = "sha256-NVngI/bJdXAFbo4ROELBKdk8PFThklxTXbLXBTIQMcg=";
+                };
+                majorVersion = lib.versions.major version;
+                fileNames =
+                  {
+                    "30" = [
+                      "fix-macos-tahoe-scrolling.patch"
+                      "fix-window-role.patch"
+                      "round-undecorated-frame.patch"
+                      "system-appearance.patch"
+                      "treesit-compatibility.patch"
+                    ];
+                  }
+                  .${majorVersion} or (throw "No emacs-plus patches registered for ${majorVersion}");
+                dir = "${emacsPlus}/patches/emacs-${majorVersion}";
+              in
+              map (name: "${dir}/${name}") fileNames;
+          };
         }
         .${variant};
 
@@ -46,11 +74,12 @@ let
           {
             "mainline" = "https://www.gnu.org/software/emacs/";
             "macport" = "https://github.com/jdtsmith/emacs-mac";
+            "plus" = "https://github.com/d12frosted/homebrew-emacs-plus";
           }
           .${variant};
         description =
           "Extensible, customizable GNU text editor"
-          + lib.optionalString (variant == "macport") " - macport variant";
+          + lib.optionalString (variant != "mainline") " - ${variant} variant";
         longDescription = ''
           GNU Emacs is an extensible, customizable text editor—and more. At its core
           is an interpreter for Emacs Lisp, a dialect of the Lisp programming
@@ -66,21 +95,38 @@ let
           interface, calendar, and more. Many of these extensions are distributed
           with GNU Emacs; others are available separately.
         ''
-        + lib.optionalString (variant == "macport") ''
+        + (
+          {
+            "macport" = ''
 
-          This release initially was built from Mitsuharu Yamamoto's patched source code
-          tailored for macOS. Moved to a fork of the latter starting with emacs v30 as the
-          original project seems to be currently dormant.
-        '';
+              This release initially was built from Mitsuharu Yamamoto's patched source code
+              tailored for macOS. Moved to a fork of the latter starting with emacs v30 as the
+              original project seems to be currently dormant.
+            '';
+            "plus" = ''
+
+              This is stock upstream Emacs, plus the patches from the
+              homebrew-emacs-plus project.  It offers a wide range of extra
+              functionality over regular Emacs package. Emacs+ intent is to give
+              the most of ‘plus’ stuff by default, leaving only controversial
+              options as opt-in.
+            '';
+          }
+          .${variant} or ""
+        );
         changelog =
           {
-            "mainline" = "https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.${version}";
             "macport" = "https://github.com/jdtsmith/emacs-mac/blob/${rev}/NEWS-mac";
+            "mainline" = "https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.${version}";
+            "plus" = "https://github.com/d12frosted/homebrew-emacs-plus/blob/master/NEWS.org";
           }
           .${variant};
         license = lib.licenses.gpl3Plus;
         maintainers =
           {
+            "macport" = with lib.maintainers; [
+              kfiz
+            ];
             "mainline" = with lib.maintainers; [
               AndersonTorres
               adisbladis
@@ -88,24 +134,23 @@ let
               lovek323
               panchoh
             ];
-            "macport" = with lib.maintainers; [
-              kfiz
+            "plus" = with lib.maintainers; [
+              hraban
             ];
           }
           .${variant};
         platforms =
           {
-            "mainline" = lib.platforms.all;
             "macport" = lib.platforms.darwin;
+            "mainline" = lib.platforms.all;
+            "plus" = lib.platforms.darwin;
           }
           .${variant};
         mainProgram = "emacs";
       }
       // meta;
     };
-in
-{
-  emacs30 = import ./make-emacs.nix (mkArgs {
+  mainlineArgs = {
     pname = "emacs";
     version = "30.2";
     variant = "mainline";
@@ -117,7 +162,10 @@ in
         path = ./inhibit-lexical-cookie-warning-67916-30.patch;
       })
     ];
-  });
+  };
+in
+{
+  emacs30 = import ./make-emacs.nix (mkArgs mainlineArgs);
 
   emacs30-macport = import ./make-emacs.nix (mkArgs {
     pname = "emacs-mac";
@@ -126,4 +174,14 @@ in
     rev = "emacs-mac-30.2";
     hash = "sha256-i/W2Xa6Vk1+T1fs6fa4wJVMLLB6BK8QAPcdmPrU8NwM=";
   });
+
+  # emacs-plus is mainline + some patches
+  emacs30-plus = import ./make-emacs.nix (
+    mkArgs (
+      mainlineArgs
+      // {
+        variant = "plus";
+      }
+    )
+  );
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1d32861a943..b36d9af36e93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10059,9 +10059,11 @@ with pkgs;
     emacs30-pgtk
 
     emacs30-macport
+    emacs30-plus
     ;
 
   emacs-macport = emacs30-macport;
+  emacs-plus = emacs30-plus;
   emacs = emacs30;
   emacs-gtk = emacs30-gtk3;
   emacs-nox = emacs30-nox;
