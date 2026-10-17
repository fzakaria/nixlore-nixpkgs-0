From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: 14.12 -> 14.13
Date: Sat, 17 Oct 2026 20:15:04 +0000
Message-ID: <575379.patch.08e5887a1212@nixpkgs.nixlore.dev>
In-Reply-To: <575379@nixpkgs.nixlore.dev>
References: <575379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575379/commits/08e5887a1212182e035beade20e2b9999d63fc96
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/Makefile.patch   | 66 +++++++++++++------
 .../fr/freefilesync/fatal_errors.patch        | 26 ++++++++
 pkgs/by-name/fr/freefilesync/package.nix      | 15 +++--
 .../skip-missing-Animal.dat.patch             | 36 +++++-----
 4 files changed, 98 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fr/freefilesync/fatal_errors.patch

diff --git a/pkgs/by-name/fr/freefilesync/Makefile.patch b/pkgs/by-name/fr/freefilesync/Makefile.patch
index 7e2a3db10590..c498b8143dd9 100644
--- a/pkgs/by-name/fr/freefilesync/Makefile.patch
+++ b/pkgs/by-name/fr/freefilesync/Makefile.patch
@@ -2,43 +2,69 @@ diff --git a/FreeFileSync/Source/Makefile b/FreeFileSync/Source/Makefile
 index 9d81055..aed0f30 100644
 --- a/FreeFileSync/Source/Makefile
 +++ b/FreeFileSync/Source/Makefile
-@@ -1,5 +1,5 @@
+@@ -1,16 +1,16 @@
+-SHELL := /bin/bash
++SHELL := bash
+ .SHELLFLAGS := -euo pipefail -c
+ #-e  exit script when last command fails
+ #-u  treat undefined variables as error
+ #-o pipefail  consider all individual calls when using pipes
+ #-c  execute the subsequent command string passed by Make
  CXX ?= g++
--exeName = FreeFileSync_$(shell arch)
-+exeName = FreeFileSync
+-exeName := FreeFileSync_$(shell arch)
++exeName := FreeFileSync
  
- CXXFLAGS += -std=c++23 -pipe -DWXINTL_NO_GETTEXT_MACRO -I../.. -I../../zenXml -include "zen/i18n.h" -include "zen/warn_static.h" \
-            -Wall -Wfatal-errors -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wno-unused-function -Wshadow -Wno-maybe-uninitialized \
-@@ -21,8 +21,9 @@ CXXFLAGS += `pkg-config --cflags libssh2`
- LDFLAGS  += `pkg-config --libs libssh2`
+ CXXFLAGS += -std=c++26 -pipe -I../.. -I../../zenXml -include "zen/i18n.h" \
+            -DWXINTL_NO_GETTEXT_MACRO -DwxNO_IMPLICIT_WXSTRING_ENCODING -DwxNO_IMPLICIT_WXSTRING_CONV_TO_PTR \
+            -Wall -Wfatal-errors -Wshadow -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wimplicit-fallthrough -Wundef -Wpedantic -Wredundant-decls \
+-           -Wno-unused-function -Wno-deprecated-enum-enum-conversion
++           -Wno-unused-function -Wno-deprecated-enum-enum-conversion \
+            -O3 -DNDEBUG
+ CXXFLAGS += -Wno-maybe-uninitialized -Wno-free-nonheap-object -Wno-restrict -Wduplicated-cond -Wlogical-op
  
- CXXFLAGS += `pkg-config --cflags gtk+-3.0`
-+LDFLAGS += `pkg-config --libs gtk+-3.0`
+@@ -32,8 +32,9 @@ CXXFLAGS += $(shell pkg-config --cflags libssh2)
+ LDFLAGS  += $(shell pkg-config --libs libssh2)
+ 
+ CXXFLAGS += $(shell pkg-config --cflags gtk+-3.0)
++LDFLAGS += $(shell pkg-config --libs gtk+-3.0)
  #treat as system headers so that warnings are hidden:
 -CXXFLAGS += -isystem/usr/include/gtk-3.0
 +CXXFLAGS += -isystem@gtk3-dev@/include/gtk-3.0
  
  #support for SELinux (optional)
- SELINUX_EXISTING=$(shell pkg-config --exists libselinux && echo YES)
+ haveSelinux := $(shell pkg-config --exists libselinux && echo YES)
 diff --git a/FreeFileSync/Source/RealTimeSync/Makefile b/FreeFileSync/Source/RealTimeSync/Makefile
 index 0be46c9..f510284 100644
 --- a/FreeFileSync/Source/RealTimeSync/Makefile
 +++ b/FreeFileSync/Source/RealTimeSync/Makefile
-@@ -1,5 +1,5 @@
+@@ -1,16 +1,16 @@
+-SHELL := /bin/bash
++SHELL := bash
+ .SHELLFLAGS := -euo pipefail -c
+ #-e  exit script when last command fails
+ #-u  treat undefined variables as error
+ #-o pipefail  consider all individual calls when using pipes
+ #-c  execute the subsequent command string passed by Make
  CXX ?= g++
--exeName = RealTimeSync_$(shell arch)
-+exeName = RealTimeSync
+-exeName := RealTimeSync_$(shell arch)
++exeName := RealTimeSync
  
- CXXFLAGS += -std=c++23 -pipe -DWXINTL_NO_GETTEXT_MACRO -I../../.. -I../../../zenXml -include "zen/i18n.h" -include "zen/warn_static.h" \
-            -Wall -Wfatal-errors -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wno-unused-function -Wshadow -Wno-maybe-uninitialized \
-@@ -9,8 +9,9 @@ LDFLAGS += -s `wx-config --libs std, aui, richtext --debug=no` -pthread
+ CXXFLAGS += -std=c++26 -pipe -I../../.. -I../../../zenXml -include "zen/i18n.h" \
+            -DWXINTL_NO_GETTEXT_MACRO -DwxNO_IMPLICIT_WXSTRING_ENCODING -DwxNO_IMPLICIT_WXSTRING_CONV_TO_PTR \
+            -Wall -Wfatal-errors -Wshadow -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wimplicit-fallthrough -Wundef -Wpedantic -Wredundant-decls \
+-           -Wno-unused-function -Wno-deprecated-enum-enum-conversion
++           -Wno-unused-function -Wno-deprecated-enum-enum-conversion \
+            -O3 -DNDEBUG
+ CXXFLAGS += -Wno-maybe-uninitialized -Wno-free-nonheap-object -Wno-restrict -Wduplicated-cond -Wlogical-op
  
+@@ -20,8 +20,9 @@ CXXFLAGS += $(shell wx-config --cxxflags --debug=no)
+ LDFLAGS  += $(shell wx-config --libs std, aui, richtext --debug=no)
  
- CXXFLAGS += `pkg-config --cflags gtk+-3.0`
-+LDFLAGS += `pkg-config --libs gtk+-3.0`
+ CXXFLAGS += $(shell pkg-config --cflags gtk+-3.0)
++LDFLAGS += $(shell pkg-config --libs gtk+-3.0)
  #treat as system headers so that warnings are hidden:
 -CXXFLAGS += -isystem/usr/include/gtk-3.0
 +CXXFLAGS += -isystem@gtk3-dev@/include/gtk-3.0
  
- cppFiles=
- cppFiles+=application.cpp
+ cppFiles :=
+ cppFiles += application.cpp
diff --git a/pkgs/by-name/fr/freefilesync/fatal_errors.patch b/pkgs/by-name/fr/freefilesync/fatal_errors.patch
new file mode 100644
index 000000000000..28cbcc84925c
--- /dev/null
+++ b/pkgs/by-name/fr/freefilesync/fatal_errors.patch
@@ -0,0 +1,26 @@
+diff --git a/xBRZ/src/xbrz.cpp b/xBRZ/src/xbrz.cpp
+index 0ddb4e1..aa52e7e 100644
+--- a/xBRZ/src/xbrz.cpp
++++ b/xBRZ/src/xbrz.cpp
+@@ -82,7 +82,7 @@ uint32_t gradientARGB(uint32_t pixFront, uint32_t pixBack)
+ //
+ 
+ 
+-#if  def __GNUC__
++#ifdef __GNUC__
+     #define FORCE_INLINE __attribute__((always_inline)) inline
+ #else
+     #define FORCE_INLINE inline
+diff --git a/zen/argon2.cpp b/zen/argon2.cpp
+index ee16a17..f58a03f 100644
+--- a/zen/argon2.cpp
++++ b/zen/argon2.cpp
+@@ -39,7 +39,7 @@
+ #include <cassert>
+ #include <cstdint>
+ 
+-#if  def __GNUC__ //including clang
++#ifdef __GNUC__ //including clang
+     #pragma GCC diagnostic ignored "-Wimplicit-fallthrough" //"this statement may fall through"
+     #pragma GCC diagnostic ignored "-Wcast-align" //"cast from 'char *' to 'blake2b *' increases required alignment from 1 to 8"
+ #endif
diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index 4f63fd0d7c9f..7ce2f69f4381 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   replaceVars,
   fetchFromGitHub,
-  fetchDebianPatch,
   copyDesktopItems,
   pkg-config,
   wrapGAppsHook3,
@@ -20,15 +19,15 @@
 }:
 
 let
-  wxwidgets_3_3_2 = wxwidgets_3_3.overrideAttrs (
+  wxwidgets_3_3_4 = wxwidgets_3_3.overrideAttrs (
     finalAttrs: previousAttrs: {
-      version = "3.3.2";
+      version = "3.3.4";
       src = fetchFromGitHub {
         owner = "wxWidgets";
         repo = "wxWidgets";
         tag = "v${finalAttrs.version}";
         fetchSubmodules = true;
-        hash = "sha256-UL1NuByKFGMQ/dhjuWRdnWTgdy4+1cD9pSls3e1mur8=";
+        hash = "sha256-J04XE/62Ih+ZnYkl3cMEAAKRnFhPmOynMbZUbozk/gY=";
       };
       patches = [
         ./wxcolorhook.patch
@@ -38,7 +37,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freefilesync";
-  version = "14.12";
+  version = "14.13";
 
   src = fetchurl {
     url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
@@ -47,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       rm -f "$out"
       tryDownload "$url" "$out"
     '';
-    hash = "sha256-PfSPmEIzRRJXgIIzrwsN0CXCAE662UX4YRayYRFMOk0=";
+    hash = "sha256-w8KbiP76gEPDg53owlLmY3pkJj9NfK5KKy9kgYg6k2A=";
   };
 
   sourceRoot = ".";
@@ -63,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./Disable_wxWidgets_uncaught_exception_handling.patch
     # ../../zen/string_traits.h:60:41: error: call of overloaded 'conversionType(wxCStrData)' is ambiguous
     ./string_traits.patch
+    # ../../zen/argon2.cpp:42:10: error: missing binary operator before token '16'
+    ./fatal_errors.patch
   ];
 
   postPatch = ''
@@ -83,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libidn2
     libssh2
     openssl
-    wxwidgets_3_3_2
+    wxwidgets_3_3_4
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch b/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
index 72f4feb4f800..66da2238c63b 100644
--- a/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
+++ b/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
@@ -2,34 +2,34 @@ diff --git a/FreeFileSync/Source/ui/gui_generated.cpp b/FreeFileSync/Source/ui/g
 index a40eea3..23ec896 100644
 --- a/FreeFileSync/Source/ui/gui_generated.cpp
 +++ b/FreeFileSync/Source/ui/gui_generated.cpp
-@@ -5553,8 +5553,6 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
-     wxBoxSizer* bSizer183;
-     bSizer183 = new wxBoxSizer( wxHORIZONTAL );
+@@ -5555,8 +5555,6 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
+ 	wxBoxSizer* bSizer183;
+ 	bSizer183 = new wxBoxSizer( wxHORIZONTAL );
  
--    m_bitmapAnimalSmall = new wxStaticBitmap( m_panelDonate, wxID_ANY, wxNullBitmap, wxDefaultPosition, wxDefaultSize, 0 );
--    bSizer183->Add( m_bitmapAnimalSmall, 0, wxALIGN_CENTER_VERTICAL|wxALL, 5 );
+-	m_bitmapAnimalSmall = new wxStaticBitmap( m_panelDonate, wxID_ANY, wxNullBitmap, wxDefaultPosition, wxDefaultSize, 0 );
+-	bSizer183->Add( m_bitmapAnimalSmall, 0, wxALIGN_CENTER_VERTICAL|wxALL, 5 );
  
-     wxPanel* m_panel39;
-     m_panel39 = new wxPanel( m_panelDonate, wxID_ANY, wxDefaultPosition, wxDefaultSize, wxTAB_TRAVERSAL );
-@@ -5567,13 +5565,11 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
-     m_staticTextDonate->Wrap( -1 );
-     m_staticTextDonate->SetForegroundColour( wxColour( 0, 0, 0 ) );
+ 	wxPanel* m_panel39;
+ 	m_panel39 = new wxPanel( m_panelDonate, wxID_ANY, wxDefaultPosition, wxDefaultSize, wxTAB_TRAVERSAL );
+@@ -5569,13 +5567,11 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
+ 	m_staticTextDonate->Wrap( -1 );
+ 	m_staticTextDonate->SetForegroundColour( wxColour( 0, 0, 0 ) );
  
--    bSizer184->Add( m_staticTextDonate, 0, wxALIGN_CENTER_HORIZONTAL|wxLEFT|wxALIGN_CENTER_VERTICAL, 10 );
+-	bSizer184->Add( m_staticTextDonate, 0, wxALIGN_CENTER_HORIZONTAL|wxLEFT|wxALIGN_CENTER_VERTICAL, 10 );
  
  
-     m_panel39->SetSizer( bSizer184 );
-     m_panel39->Layout();
-     bSizer184->Fit( m_panel39 );
--    bSizer183->Add( m_panel39, 1, wxTOP|wxBOTTOM|wxRIGHT|wxEXPAND, 5 );
+ 	m_panel39->SetSizer( bSizer184 );
+ 	m_panel39->Layout();
+ 	bSizer184->Fit( m_panel39 );
+-	bSizer183->Add( m_panel39, 1, wxTOP|wxBOTTOM|wxRIGHT|wxEXPAND, 5 );
  
  
-     m_panelDonate->SetSizer( bSizer183 );
+ 	m_panelDonate->SetSizer( bSizer183 );
 diff --git a/FreeFileSync/Source/ui/small_dlgs.cpp b/FreeFileSync/Source/ui/small_dlgs.cpp
 index 933fe81..734201f 100644
 --- a/FreeFileSync/Source/ui/small_dlgs.cpp
 +++ b/FreeFileSync/Source/ui/small_dlgs.cpp
-@@ -137,9 +137,6 @@ AboutDlg::AboutDlg(wxWindow* parent) : AboutDlgGenerated(parent)
+@@ -136,9 +136,6 @@ AboutDlg::AboutDlg(wxWindow* parent) : AboutDlgGenerated(parent)
  
      wxImage::AddHandler(new wxJPEGHandler /*ownership passed*/); //activate support for .jpg files
  
@@ -53,5 +53,5 @@ index 933fe81..734201f 100644
 -        m_staticTextDonate->Wrap(textWidth - 10 /*left gap*/); //wrap *after* changing font size
 +        m_staticTextDonate->Wrap(textWidth - 20); //wrap *after* changing font size
      }
-     //--------------------------------------------------------------------------
+     Layout(); //...or image looks squashed [Win11/macOS]
  
