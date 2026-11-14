From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alpaca: refactor
Date: Sat, 14 Nov 2026 21:46:41 +0000
Message-ID: <588366.patch.3b5cc480da52@nixpkgs.nixlore.dev>
In-Reply-To: <588366@nixpkgs.nixlore.dev>
References: <588366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588366/commits/3b5cc480da5219a735b701ebaa50662bac02dc5b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 69 +++++++++++++++---------------
 1 file changed, 34 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 588d13a11f47..cc1eef9cab0d 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -3,27 +3,26 @@
   python3Packages,
   fetchFromGitHub,
   appstream,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  wrapGAppsHook4,
+  bash,
+  blueprint-compiler,
   desktop-file-utils,
-  libadwaita,
+  glib-networking,
+  gobject-introspection,
   gtksourceview5,
-  xdg-utils,
-  ollama,
-  vte-gtk4,
+  libadwaita,
+  libportal,
   libspelling,
+  meson,
+  ninja,
   nix-update-script,
-  blueprint-compiler,
-  libportal,
-  webkitgtk_6_0,
+  ollama,
   pipewire,
-  glib-networking,
-  bash,
+  pkg-config,
+  vte-gtk4,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+  xdg-utils,
 }:
-
 let
   pythonPackages = python3Packages.overrideScope (
     self: super: {
@@ -50,49 +49,49 @@ pythonPackages.buildPythonApplication rec {
 
   nativeBuildInputs = [
     appstream
+    blueprint-compiler
+    desktop-file-utils
+    gobject-introspection
     meson
     ninja
     pkg-config
-    gobject-introspection
     wrapGAppsHook4
-    desktop-file-utils
-    blueprint-compiler
   ];
 
   buildInputs = [
-    libadwaita
+    glib-networking
     gtksourceview5
-    vte-gtk4
-    libspelling
+    libadwaita
     libportal
-    webkitgtk_6_0
+    libspelling
     pipewire # pipewiresrc
-    glib-networking
+    vte-gtk4
+    webkitgtk_6_0
   ];
 
   dependencies =
     with pythonPackages;
     [
-      pygobject3
-      requests
-      pillow
+      gst-python
       html2text
-      youtube-transcript-api
-      pydbus
-      odfpy
-      pyicu
+      markitdown
       matplotlib
+      odfpy
       openai
-      markitdown
-      gst-python
       opencv4
-      zstandard
-      pythonPackages.ollama
       pandas
+      pillow
+      pydbus
+      pygobject3
+      pyicu
+      pythonPackages.ollama
+      requests
+      youtube-transcript-api
+      zstandard
     ]
-    ++ markitdown.optional-dependencies.pptx
     ++ markitdown.optional-dependencies.docx
     ++ markitdown.optional-dependencies.pdf
+    ++ markitdown.optional-dependencies.pptx
     ++ markitdown.optional-dependencies.youtube-transcription
     ++ lib.concatAttrValues optional-dependencies;
 
