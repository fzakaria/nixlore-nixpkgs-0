From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxsvg: rename from wxSVG
Date: Thu, 12 Feb 2026 04:17:34 +0000
Message-ID: <489649.patch.a8b636ac2bc2@nixpkgs.nixlore.dev>
In-Reply-To: <489649@nixpkgs.nixlore.dev>
References: <489649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489649/commits/a8b636ac2bc21c4aec3e269e322dd9fb480ad197
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/dv/dvdstyler/package.nix |  4 +-
 pkgs/by-name/wx/wxSVG/package.nix     | 56 ---------------------------
 pkgs/by-name/wx/wxsvg/package.nix     | 56 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix            |  1 +
 4 files changed, 59 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/wx/wxSVG/package.nix
 create mode 100644 pkgs/by-name/wx/wxsvg/package.nix

diff --git a/pkgs/by-name/dv/dvdstyler/package.nix b/pkgs/by-name/dv/dvdstyler/package.nix
index ff6ef0bd0110..23c861c75303 100644
--- a/pkgs/by-name/dv/dvdstyler/package.nix
+++ b/pkgs/by-name/dv/dvdstyler/package.nix
@@ -19,7 +19,7 @@
   pkg-config,
   wrapGAppsHook3,
   wxGTK32,
-  wxSVG,
+  wxsvg,
   xine-ui,
   xmlto,
   zip,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libexif
     libjpeg
-    wxSVG
+    wxsvg
     wxGTK32
     xine-ui
   ]
diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
deleted file mode 100644
index 7897c22e7935..000000000000
--- a/pkgs/by-name/wx/wxSVG/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cairo,
-  expat,
-  ffmpeg,
-  libexif,
-  pango,
-  pkg-config,
-  wxGTK32,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wxsvg";
-  version = "1.5.25";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/wxsvg/wxsvg/${finalAttrs.version}/wxsvg-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-W/asaDG1S9Ga70jN6PoFctu2PzCu6dUyP2vms/MmU0s=";
-  };
-
-  postPatch = ''
-    # Apply upstream patch for gcc-13 support:
-    #   https://sourceforge.net/p/wxsvg/git/ci/7b17fe365fb522618fb3520d7c5c1109b138358f/
-    sed -i src/cairo/SVGCanvasCairo.cpp -e '1i #include <cstdint>'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    expat
-    ffmpeg
-    libexif
-    pango
-    wxGTK32
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://wxsvg.sourceforge.net/";
-    description = "SVG manipulation library built with wxWidgets";
-    mainProgram = "svgview";
-    longDescription = ''
-      wxSVG is C++ library to create, manipulate and render Scalable Vector
-      Graphics (SVG) files with the wxWidgets toolkit.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    inherit (wxGTK32.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/wx/wxsvg/package.nix b/pkgs/by-name/wx/wxsvg/package.nix
new file mode 100644
index 000000000000..7897c22e7935
--- /dev/null
+++ b/pkgs/by-name/wx/wxsvg/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cairo,
+  expat,
+  ffmpeg,
+  libexif,
+  pango,
+  pkg-config,
+  wxGTK32,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxsvg";
+  version = "1.5.25";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/wxsvg/wxsvg/${finalAttrs.version}/wxsvg-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-W/asaDG1S9Ga70jN6PoFctu2PzCu6dUyP2vms/MmU0s=";
+  };
+
+  postPatch = ''
+    # Apply upstream patch for gcc-13 support:
+    #   https://sourceforge.net/p/wxsvg/git/ci/7b17fe365fb522618fb3520d7c5c1109b138358f/
+    sed -i src/cairo/SVGCanvasCairo.cpp -e '1i #include <cstdint>'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    expat
+    ffmpeg
+    libexif
+    pango
+    wxGTK32
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://wxsvg.sourceforge.net/";
+    description = "SVG manipulation library built with wxWidgets";
+    mainProgram = "svgview";
+    longDescription = ''
+      wxSVG is C++ library to create, manipulate and render Scalable Vector
+      Graphics (SVG) files with the wxWidgets toolkit.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    inherit (wxGTK32.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..611d97f2975c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1986,6 +1986,7 @@ mapAliases {
   wring = throw "'wring' has been removed since it has been abandoned upstream"; # Added 2025-11-07
   write_stylus = throw "'write_stylus' has been renamed to/replaced by 'styluslabs-write-bin'"; # Converted to throw 2025-10-27
   wxGTK33 = wxwidgets_3_3; # Added 2025-07-20
+  wxSVG = warnAlias "'wxSVG' has been renamed to 'wxsvg'" wxsvg;
   xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
   xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
   xcb-util-cursor = libxcb-cursor; # Added 2026-02-04
