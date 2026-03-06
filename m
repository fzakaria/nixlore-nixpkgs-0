From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxmaxima: migrate to by-name
Date: Fri, 06 Mar 2026 08:47:44 +0000
Message-ID: <497137.patch.df5f0e2053f5@nixpkgs.nixlore.dev>
In-Reply-To: <497137@nixpkgs.nixlore.dev>
References: <497137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497137/commits/df5f0e2053f5c8b2d047e0f59c586c0459a37fe5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/wxmaxima/default.nix         | 56 -------------------
 pkgs/by-name/wx/wxmaxima/package.nix          | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 3 files changed, 56 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/science/math/wxmaxima/default.nix
 create mode 100644 pkgs/by-name/wx/wxmaxima/package.nix

diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
deleted file mode 100644
index c05d363566ea..000000000000
--- a/pkgs/applications/science/math/wxmaxima/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  cmake,
-  gettext,
-  maxima,
-  wxGTK,
-  adwaita-icon-theme,
-  glib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wxmaxima";
-  version = "26.01.0";
-
-  src = fetchFromGitHub {
-    owner = "wxMaxima-developers";
-    repo = "wxmaxima";
-    rev = "Version-${finalAttrs.version}";
-    hash = "sha256-RoFOmBro8Oo6P3gglaz8ofkrhwxnwy6Rf0po3jOY5D4=";
-  };
-
-  buildInputs = [
-    wxGTK
-    maxima
-    # So it won't embed svg files into headers.
-    adwaita-icon-theme
-    # So it won't crash under Sway.
-    glib
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    cmake
-    gettext
-  ];
-
-  cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
-  ];
-
-  preConfigure = ''
-    gappsWrapperArgs+=(--prefix PATH ":" ${maxima}/bin)
-  '';
-
-  meta = {
-    description = "Cross platform GUI for the computer algebra system Maxima";
-    mainProgram = "wxmaxima";
-    license = lib.licenses.gpl2;
-    homepage = "https://wxmaxima-developers.github.io/wxmaxima/";
-    maintainers = with lib.maintainers; [ doronbehar ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
new file mode 100644
index 000000000000..f22dc9cba856
--- /dev/null
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  cmake,
+  gettext,
+  maxima,
+  wxwidgets_3_2,
+  adwaita-icon-theme,
+  glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxmaxima";
+  version = "26.01.0";
+
+  src = fetchFromGitHub {
+    owner = "wxMaxima-developers";
+    repo = "wxmaxima";
+    rev = "Version-${finalAttrs.version}";
+    hash = "sha256-RoFOmBro8Oo6P3gglaz8ofkrhwxnwy6Rf0po3jOY5D4=";
+  };
+
+  buildInputs = [
+    wxwidgets_3_2
+    maxima
+    # So it won't embed svg files into headers.
+    adwaita-icon-theme
+    # So it won't crash under Sway.
+    glib
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    cmake
+    gettext
+  ];
+
+  cmakeFlags = [
+    "-DwxWidgets_LIBRARIES=${wxwidgets_3_2}/lib"
+  ];
+
+  preConfigure = ''
+    gappsWrapperArgs+=(--prefix PATH ":" ${maxima}/bin)
+  '';
+
+  meta = {
+    description = "Cross platform GUI for the computer algebra system Maxima";
+    mainProgram = "wxmaxima";
+    license = lib.licenses.gpl2;
+    homepage = "https://wxmaxima-developers.github.io/wxmaxima/";
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 803a078e5245..832cbd078aa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11941,12 +11941,6 @@ with pkgs;
     lisp-compiler = ecl;
   };
 
-  wxmaxima = callPackage ../applications/science/math/wxmaxima {
-    wxGTK = wxwidgets_3_2.override {
-      withWebKit = true;
-    };
-  };
-
   yacas-gui = yacas.override {
     enableGui = true;
     enableJupyter = false;
