From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] wxwidgets-prusa3d: init at 3.1.4
Date: Sun, 01 Nov 2026 15:21:28 +0000
Message-ID: <581801.patch.bf5fc5d4c278@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/bf5fc5d4c278e00450247a24b22fcd634e14980d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't follow the Nixpkgs version numbering requirements to allow
this package to be dropped into the definition for super-slicer without
causing any rebuilds.
---
 ...-fix-assertion-using-hide-in-destroy.patch |  43 +++++++
 pkgs/by-name/wx/wxwidgets-prusa3d/package.nix | 112 ++++++++++++++++++
 2 files changed, 155 insertions(+)
 create mode 100644 pkgs/by-name/wx/wxwidgets-prusa3d/0001-fix-assertion-using-hide-in-destroy.patch
 create mode 100644 pkgs/by-name/wx/wxwidgets-prusa3d/package.nix

diff --git a/pkgs/by-name/wx/wxwidgets-prusa3d/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/wx/wxwidgets-prusa3d/0001-fix-assertion-using-hide-in-destroy.patch
new file mode 100644
index 000000000000..ca9eb8bf612a
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets-prusa3d/0001-fix-assertion-using-hide-in-destroy.patch
@@ -0,0 +1,43 @@
+commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
+Author: Tim Kosse <tim.kosse@filezilla-project.org>
+Date:   Sat Aug 26 15:37:30 2017 +0200
+
+    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
+
+diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
+index ef693690c5..8d07812031 100644
+--- a/src/common/toplvcmn.cpp
++++ b/src/common/toplvcmn.cpp
+@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
+     // any more as no events will be sent to the hidden window and without idle
+     // events we won't prune wxPendingDelete list and the application won't
+     // terminate
+-    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
+-                                     end = wxTopLevelWindows.end();
+-          i != end;
+-          ++i )
+-    {
+-        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
+-        if ( win != this && win->IsShown() )
++    if ( IsShown() ) {
++        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
++                                         end = wxTopLevelWindows.end();
++              i != end;
++              ++i )
+         {
+-            // there remains at least one other visible TLW, we can hide this
+-            // one
+-            Hide();
++            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
++            if ( win != this && win->IsShown() )
++            {
++                // there remains at least one other visible TLW, we can hide this
++                // one
++                Hide();
+ 
+-            break;
++                break;
++            }
+         }
+     }
+ 
diff --git a/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix b/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix
new file mode 100644
index 000000000000..60cbc4a21370
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libsm,
+  libxinerama,
+  libxtst,
+  libxxf86vm,
+  pkg-config,
+  xorgproto,
+  libpng,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxwidgets-prusa3d-patched";
+  version = "3.1.4";
+
+  src = fetchFromGitHub {
+    owner = "prusa3d";
+    repo = "wxWidgets";
+    rev = "489f6118256853cf5b299d595868641938566cdb";
+    hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
+    fetchSubmodules = true;
+  };
+
+  patches = [ ./0001-fix-assertion-using-hide-in-destroy.patch ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    gtk3
+    libsm
+    libxinerama
+    libxtst
+    libxxf86vm
+    xorgproto
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libGLU
+  ++ lib.optional stdenv.hostPlatform.isDarwin libpng;
+
+  configureFlags = [
+    "--disable-precomp-headers"
+    # This is the default option, but be explicit
+    "--disable-monolithic"
+    "--enable-mediactrl"
+    "--disable-compat28"
+    "--enable-compat30"
+  ]
+  ++ [ "--enable-unicode" ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "--with-opengl"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
+    "--with-osx_cocoa"
+    "--with-libiconv"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--enable-webview"
+    "--enable-webviewwebkit"
+  ];
+
+  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+    SEARCH_LIB = toString [
+      "${libGLU.out}/lib"
+      "${libGL.out}/lib"
+    ];
+  };
+
+  preConfigure = ''
+    substituteInPlace configure --replace \
+      'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
+    substituteInPlace configure --replace \
+      'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
+    substituteInPlace configure --replace \
+      /usr /no-such-path
+  '';
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
