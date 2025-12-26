From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfpc: Remove webkitgtk from Darwin build
Date: Fri, 26 Dec 2025 16:30:57 +0000
Message-ID: <474378.patch.c4475be0ae42@nixpkgs.nixlore.dev>
In-Reply-To: <474378@nixpkgs.nixlore.dev>
References: <474378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474378/commits/c4475be0ae42492b587333c23ce59daed3cc4459
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfpc/default.nix | 44 +++++++++++++++---------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index ba2cf235620e..8a43134d20d7 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -20,6 +20,8 @@
   discount,
   json-glib,
   nix-update-script,
+  libsoup_3,
+  librsvg,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,22 +44,32 @@ stdenv.mkDerivation rec {
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    gtk3
-    libgee
-    poppler
-    libpthreadstubs
-    gstreamer
-    gst-plugins-base
-    (gst-plugins-good.override { gtkSupport = true; })
-    gst-libav
-    qrencode
-    webkitgtk_4_1
-    discount
-    json-glib
-  ];
-
-  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MOVIES" false);
+  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MDVIEW" false);
+  buildInputs =
+    let
+      platformBuildInputs =
+        if stdenv.hostPlatform.isDarwin then
+          [ librsvg ]
+        else
+          [
+            libpthreadstubs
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
 
   passthru.updateScript = nix-update-script { };
 
