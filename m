From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfpc: migrate to by-name
Date: Sun, 31 May 2026 23:13:47 +0000
Message-ID: <526536.patch.793208e1509d@nixpkgs.nixlore.dev>
In-Reply-To: <526536@nixpkgs.nixlore.dev>
References: <526536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526536/commits/793208e1509de1b5a72eb8555958ed7d8d244002
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfpc/default.nix | 85 ----------------------
 pkgs/by-name/pd/pdfpc/package.nix        | 91 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  9 ---
 3 files changed, 91 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/misc/pdfpc/default.nix
 create mode 100644 pkgs/by-name/pd/pdfpc/package.nix

diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
deleted file mode 100644
index 04808cbdca0f..000000000000
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  vala,
-  gtk3,
-  libgee,
-  poppler,
-  libpthread-stubs,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  gst-libav,
-  gobject-introspection,
-  wrapGAppsHook3,
-  qrencode,
-  webkitgtk_4_1,
-  discount,
-  json-glib,
-  nix-update-script,
-  libsoup_3,
-  librsvg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pdfpc";
-  version = "4.7.0";
-
-  src = fetchFromGitHub {
-    repo = "pdfpc";
-    owner = "pdfpc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fPhCrn1ELC03/II+e021BUNJr1OKCBIcFCM7z+2Oo+s=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    vala
-    # For setup hook
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MDVIEW" false);
-  buildInputs =
-    let
-      platformBuildInputs =
-        if stdenv.hostPlatform.isDarwin then
-          [ librsvg ]
-        else
-          [
-            libpthread-stubs
-            webkitgtk_4_1
-          ];
-    in
-    [
-      (gst-plugins-good.override { gtkSupport = true; })
-      discount
-      gst-libav
-      gst-plugins-base
-      gstreamer
-      gtk3
-      json-glib
-      libgee
-      libsoup_3
-      poppler
-      qrencode
-    ]
-    ++ platformBuildInputs;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Presenter console with multi-monitor support for PDF files";
-    mainProgram = "pdfpc";
-    homepage = "https://pdfpc.github.io/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pSub ];
-    platforms = lib.platforms.unix;
-  };
-
-})
diff --git a/pkgs/by-name/pd/pdfpc/package.nix b/pkgs/by-name/pd/pdfpc/package.nix
new file mode 100644
index 000000000000..2ed860b14977
--- /dev/null
+++ b/pkgs/by-name/pd/pdfpc/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  vala,
+  gtk3,
+  libgee,
+  poppler,
+  libpthread-stubs,
+  gst_all_1,
+  gobject-introspection,
+  wrapGAppsHook3,
+  qrencode,
+  webkitgtk_4_1,
+  discount,
+  json-glib,
+  nix-update-script,
+  libsoup_3,
+  librsvg,
+}:
+
+let
+  inherit (gst_all_1)
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-libav
+    ;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdfpc";
+  version = "4.7.0";
+
+  src = fetchFromGitHub {
+    repo = "pdfpc";
+    owner = "pdfpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fPhCrn1ELC03/II+e021BUNJr1OKCBIcFCM7z+2Oo+s=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    vala
+    # For setup hook
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MDVIEW" false);
+  buildInputs =
+    let
+      platformBuildInputs =
+        if stdenv.hostPlatform.isDarwin then
+          [ librsvg ]
+        else
+          [
+            libpthread-stubs
+            webkitgtk_4_1
+          ];
+    in
+    [
+      (gst-plugins-good.override { gtkSupport = true; })
+      discount
+      gst-libav
+      gst-plugins-base
+      gstreamer
+      gtk3
+      json-glib
+      libgee
+      libsoup_3
+      poppler
+      qrencode
+    ]
+    ++ platformBuildInputs;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Presenter console with multi-monitor support for PDF files";
+    mainProgram = "pdfpc";
+    homepage = "https://pdfpc.github.io/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.unix;
+  };
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79f255ec1773..e4a1269cd3c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9179,15 +9179,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pdfpc = callPackage ../applications/misc/pdfpc {
-    inherit (gst_all_1)
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-libav
-      ;
-  };
-
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
   pidginPackages = recurseIntoAttrs (
