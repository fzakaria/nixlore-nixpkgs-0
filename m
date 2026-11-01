From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] super-slicer: use properly packaged wxwidgets-prusa3d
Date: Sun, 01 Nov 2026 15:21:29 +0000
Message-ID: <581801.patch.757dd1923313@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/757dd1923313b087eaa031ef6446bc8db9dd53a0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No derivation changes as a result of this commit.
---
 ...-fix-assertion-using-hide-in-destroy.patch | 43 -------------------
 pkgs/by-name/su/super-slicer/package.nix      | 21 ++-------
 2 files changed, 3 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch

diff --git a/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
index 5130dabe53fa..520a79832620 100644
--- a/pkgs/by-name/su/super-slicer/package.nix
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   fetchpatch,
   makeDesktopItem,
-  wxwidgets_3_1,
+  wxwidgets-prusa3d,
   prusa-slicer,
   libspnav,
   opencascade-occt_7_6,
@@ -25,28 +25,13 @@ let
     ./no-ilmbase.patch
   ];
 
-  wxwidgets_3_1-prusa = wxwidgets_3_1.overrideAttrs (old: {
-    pname = "wxwidgets-prusa3d-patched";
-    version = "3.1.4";
-    src = fetchFromGitHub {
-      owner = "prusa3d";
-      repo = "wxWidgets";
-      rev = "489f6118256853cf5b299d595868641938566cdb";
-      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
-      fetchSubmodules = true;
-    };
-    patches = [
-      ./0001-fix-assertion-using-hide-in-destroy.patch
-    ];
-  });
-
   versions = {
     stable = {
       version = "2.5.59.13";
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
       overrides = {
-        wxGTK-override = wxwidgets_3_1-prusa;
+        wxGTK-override = wxwidgets-prusa3d;
       };
     };
     latest = {
@@ -54,7 +39,7 @@ let
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
       overrides = {
-        wxGTK-override = wxwidgets_3_1-prusa;
+        wxGTK-override = wxwidgets-prusa3d;
       };
     };
     beta = {
