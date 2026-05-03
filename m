From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solaar: add Darwin support
Date: Sun, 03 May 2026 05:27:44 +0000
Message-ID: <516041.patch.2625a3f6d9e7@nixpkgs.nixlore.dev>
In-Reply-To: <516041@nixpkgs.nixlore.dev>
References: <516041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516041/commits/2625a3f6d9e791550cd2286d5b0b7b5025c96978
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this stage, a lot of icons are broken, but that will be fixed by
https://github.com/NixOS/nixpkgs/pull/516039.
---
 pkgs/by-name/so/solaar/package.nix | 47 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index 516bb33748d8..a38cadd5856c 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -1,11 +1,13 @@
 {
   fetchFromGitHub,
   lib,
+  stdenv,
   gobject-introspection,
   gtk3,
   python3Packages,
   wrapGAppsHook3,
   gdk-pixbuf,
+  hidapi,
   libappindicator,
   librsvg,
   upower,
@@ -39,27 +41,35 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gdk-pixbuf
     gobject-introspection
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     udevCheckHook
   ];
 
   buildInputs = [
-    libappindicator
     librsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libappindicator
     upower
   ];
 
-  propagatedBuildInputs = with python3Packages; [
-    evdev
-    dbus-python
-    gtk3
-    hid-parser
-    psutil
-    pygobject3
-    pyudev
-    pyyaml
-    typing-extensions
-    python-xlib
-  ];
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      gtk3
+      hid-parser
+      psutil
+      pygobject3
+      pyudev
+      pyyaml
+      typing-extensions
+      python-xlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      evdev
+      dbus-python
+    ];
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
@@ -67,7 +77,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-cov-stub
   ];
 
-  preConfigure = ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace lib/solaar/listener.py \
       --replace-fail getfacl "${lib.getExe' acl "getfacl"}"
   '';
@@ -84,8 +94,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : '${lib.makeLibraryPath [ hidapi ]}')
   '';
 
+  env.DYLD_LIBRARY_PATH = lib.optionalString stdenv.hostPlatform.isDarwin (
+    lib.makeLibraryPath [ hidapi ]
+  );
+
   pythonImportsCheck = [
     "solaar"
     "solaar.gtk"
@@ -113,6 +130,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       oxalica
       ilkecan
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
