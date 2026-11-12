From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: migrate to by-name
Date: Thu, 12 Nov 2026 23:53:17 +0000
Message-ID: <587428.patch.42a658814c67@nixpkgs.nixlore.dev>
In-Reply-To: <587428@nixpkgs.nixlore.dev>
References: <587428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587428/commits/42a658814c6760ee68ba46e1457eb98af2f9a404
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/nyxt/default.nix      | 122 ------------------
 pkgs/by-name/ny/nyxt/package.nix              | 117 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  12 --
 3 files changed, 117 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/nyxt/default.nix
 create mode 100644 pkgs/by-name/ny/nyxt/package.nix

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
deleted file mode 100644
index 84cae74b7ff8..000000000000
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  stdenv,
-  lib,
-  testers,
-  wrapGAppsHook3,
-  fetchzip,
-  sbcl,
-  pkg-config,
-  libfixposix,
-  gobject-introspection,
-  gsettings-desktop-schemas,
-  glib-networking,
-  gtk3,
-  glib,
-  gdk-pixbuf,
-  cairo,
-  pango,
-  webkitgtk_4_1,
-  openssl,
-  sqlite,
-  gstreamer,
-  gst-libav,
-  gst-plugins-base,
-  gst-plugins-good,
-  gst-plugins-bad,
-  gst-plugins-ugly,
-  xdg-utils,
-  xclip,
-  wl-clipboard,
-  nix-update-script,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nyxt";
-  version = "3.12.0";
-
-  src = fetchzip {
-    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
-    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  buildInputs = [
-    sbcl
-    # for groveller
-    pkg-config
-    libfixposix
-    # for gappsWrapper
-    gobject-introspection
-    gsettings-desktop-schemas
-    glib-networking
-    gtk3
-    gstreamer
-    gst-libav
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ];
-
-  # for cffi
-  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
-    glib
-    gobject-introspection
-    gdk-pixbuf
-    cairo
-    pango
-    gtk3
-    webkitgtk_4_1
-    openssl
-    sqlite
-    libfixposix
-  ];
-
-  postConfigure = ''
-    export CL_SOURCE_REGISTRY="$(pwd)/_build//"
-    export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
-    export PREFIX="$out"
-    export NYXT_VERSION="$version"
-  '';
-
-  # don't refresh from git
-  makeFlags = [
-    "all"
-    "NYXT_SUBMODULES=false"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-    gappsWrapperArgs+=(--prefix PATH : "${
-      lib.makeBinPath [
-        xdg-utils
-        xclip
-        wl-clipboard
-      ]
-    }")
-  '';
-
-  # prevent corrupting core in exe
-  dontStrip = true;
-
-  passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-    updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) nyxt; };
-  };
-
-  meta = {
-    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
-    mainProgram = "nyxt";
-    homepage = "https://nyxt.atlas.engineer";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      lewo
-      dariof4
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ny/nyxt/package.nix b/pkgs/by-name/ny/nyxt/package.nix
new file mode 100644
index 000000000000..b2139c51e34c
--- /dev/null
+++ b/pkgs/by-name/ny/nyxt/package.nix
@@ -0,0 +1,117 @@
+{
+  stdenv,
+  lib,
+  testers,
+  wrapGAppsHook3,
+  fetchzip,
+  sbcl_2_4_6,
+  pkg-config,
+  libfixposix,
+  gobject-introspection,
+  gsettings-desktop-schemas,
+  glib-networking,
+  gtk3,
+  glib,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  webkitgtk_4_1,
+  openssl,
+  sqlite,
+  gst_all_1,
+  xdg-utils,
+  xclip,
+  wl-clipboard,
+  nix-update-script,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nyxt";
+  version = "3.12.0";
+
+  src = fetchzip {
+    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
+    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  buildInputs = [
+    sbcl_2_4_6
+    # for groveller
+    pkg-config
+    libfixposix
+    # for gappsWrapper
+    gobject-introspection
+    gsettings-desktop-schemas
+    glib-networking
+    gtk3
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+  ];
+
+  # for cffi
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
+    glib
+    gobject-introspection
+    gdk-pixbuf
+    cairo
+    pango
+    gtk3
+    webkitgtk_4_1
+    openssl
+    sqlite
+    libfixposix
+  ];
+
+  postConfigure = ''
+    export CL_SOURCE_REGISTRY="$(pwd)/_build//"
+    export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
+    export PREFIX="$out"
+    export NYXT_VERSION="$version"
+  '';
+
+  # don't refresh from git
+  makeFlags = [
+    "all"
+    "NYXT_SUBMODULES=false"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
+    gappsWrapperArgs+=(--prefix PATH : "${
+      lib.makeBinPath [
+        xdg-utils
+        xclip
+        wl-clipboard
+      ]
+    }")
+  '';
+
+  # prevent corrupting core in exe
+  dontStrip = true;
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) nyxt; };
+  };
+
+  meta = {
+    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
+    mainProgram = "nyxt";
+    homepage = "https://nyxt.atlas.engineer";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      lewo
+      dariof4
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 321bd7f47897..246c2e33fbe8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2174,18 +2174,6 @@ with pkgs;
     withCloudUi = true;
   };
 
-  nyxt = callPackage ../applications/networking/browsers/nyxt {
-    sbcl = sbcl_2_4_6;
-    inherit (gst_all_1)
-      gstreamer
-      gst-libav
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-      ;
-  };
-
   nodejs = nodejs_24;
   nodejs-slim = nodejs-slim_24;
 
