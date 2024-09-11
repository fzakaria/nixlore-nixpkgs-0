From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] python3Packages.xen: init
Date: Wed, 11 Sep 2024 15:55:35 +0000
Message-ID: <341215.patch.d72a9b787c42@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/d72a9b787c425e0612475c8999e516888fcc21d6
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/xen/generic/default.nix             | 10 ++++++----
 pkgs/applications/virtualization/xen/packages.nix      | 10 ++++++----
 pkgs/top-level/python-packages.nix                     |  9 +++++++++
 3 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index 250e5a41bfc1..5b19f13ec479 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -25,7 +25,7 @@ versionDefinition:
   ncurses,
   ocamlPackages,
   perl,
-  python311Packages,
+  python3,
   systemdMinimal,
   xz,
   yajl,
@@ -323,6 +323,7 @@ stdenv.mkDerivation (finalAttrs: {
     "doc" # The full Xen documentation in HTML format.
     "dev" # Development headers.
     "boot" # xen.gz kernel, policy file if Flask is enabled, xen.efi if EFI is enabled.
+    # TODO: Python package to be in separate output/package.
   ];
 
   # Main Xen source.
@@ -345,10 +346,11 @@ stdenv.mkDerivation (finalAttrs: {
       flex
       pandoc
       pkg-config
+      python3.pkgs.setuptools
     ]
     ++ lib.lists.optionals withInternalQEMU [
       ninja
-      python311Packages.sphinx
+      python3.pkgs.sphinx
     ];
   buildInputs =
     [
@@ -362,7 +364,7 @@ stdenv.mkDerivation (finalAttrs: {
       lzo
       ncurses
       perl
-      python311Packages.python
+      python3
       xz
       yajl
       zlib
@@ -373,7 +375,7 @@ stdenv.mkDerivation (finalAttrs: {
       ocamlPackages.ocaml
 
       # Python Fixes
-      python311Packages.wrapPython
+      python3.pkgs.wrapPython
     ]
     ++ lib.lists.optionals withInternalQEMU [
       glib
diff --git a/pkgs/applications/virtualization/xen/packages.nix b/pkgs/applications/virtualization/xen/packages.nix
index 7402edc8bc70..a3e4447c8a86 100644
--- a/pkgs/applications/virtualization/xen/packages.nix
+++ b/pkgs/applications/virtualization/xen/packages.nix
@@ -1,4 +1,4 @@
-{ callPackage }:
+{ python311, callPackage }:
 let
   standard = {
     meta = {
@@ -24,10 +24,12 @@ let
       '';
     };
   };
+  # FIXME: Broken with python 3.12+ due to https://github.com/NixOS/nixpkgs/issues/253751
+  python = python311;
 in
 # TODO: generalise this to automatically generate both Xen variants for each ./<version>/default.nix.
 rec {
-  xen_4_19 = callPackage ./4.19/default.nix { inherit (standard) meta; };
+  xen_4_19 = callPackage ./4.19/default.nix { inherit (standard) meta; inherit python; };
   xen_4_19-slim = xen_4_19.override {
     withInternalQEMU = false;
     withInternalSeaBIOS = false;
@@ -36,7 +38,7 @@ rec {
     inherit (slim) meta;
   };
 
-  xen_4_18 = callPackage ./4.18/default.nix { inherit (standard) meta; };
+  xen_4_18 = callPackage ./4.18/default.nix { inherit (standard) meta; inherit python; };
   xen_4_18-slim = xen_4_18.override {
     withInternalQEMU = false;
     withInternalSeaBIOS = false;
@@ -45,7 +47,7 @@ rec {
     inherit (slim) meta;
   };
 
-  xen_4_17 = callPackage ./4.17/default.nix { inherit (standard) meta; };
+  xen_4_17 = callPackage ./4.17/default.nix { inherit (standard) meta; inherit python; };
   xen_4_17-slim = xen_4_17.override {
     withInternalQEMU = false;
     withInternalSeaBIOS = false;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24c7a21956a2..2621d3bb1e7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17543,6 +17543,15 @@ self: super: with self; {
 
   xattr = callPackage ../development/python-modules/xattr { };
 
+  # I don't think it is worth to have different versions of this library,
+  # xen api promises to be good enough to believe that newer library will
+  # work with older xen for some time.
+  # It should at least be a separate output for python.
+  # FIXME: Broken with python 3.12+ due to https://github.com/NixOS/nixpkgs/issues/253751
+  xen = toPythonModule (pkgs.xen.override {
+    python3 = python;
+  });
+
   xbox-webapi = callPackage ../development/python-modules/xbox-webapi { };
 
   xboxapi = callPackage ../development/python-modules/xboxapi { };
