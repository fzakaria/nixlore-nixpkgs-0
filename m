From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] virt-top: move to by-name
Date: Sun, 20 Sep 2026 18:10:58 +0000
Message-ID: <565300.patch.f9bf64f66ab8@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/f9bf64f66ab83641934dca2a6a9fb7403a6d7426
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../virtualization/virt-top/default.nix       | 61 -----------------
 .../virt-top/gettext-0.25.patch               | 10 ---
 pkgs/by-name/vi/virt-top/gettext-0.25.patch   | 10 +++
 pkgs/by-name/vi/virt-top/package.nix          | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 75 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/virt-top/default.nix
 delete mode 100644 pkgs/applications/virtualization/virt-top/gettext-0.25.patch
 create mode 100644 pkgs/by-name/vi/virt-top/gettext-0.25.patch
 create mode 100644 pkgs/by-name/vi/virt-top/package.nix

diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
deleted file mode 100644
index 57fe22216e59..000000000000
--- a/pkgs/applications/virtualization/virt-top/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  ocamlPackages,
-  autoreconfHook,
-  libxml2,
-  pkg-config,
-  getopt,
-  gettext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "virt-top";
-  version = "1.1.2";
-
-  src = fetchgit {
-    url = "git://git.annexia.org/virt-top.git";
-    rev = "v${version}";
-    hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
-  };
-
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    getopt
-    ocamlPackages.ocaml
-    ocamlPackages.findlib
-  ];
-  buildInputs =
-    with ocamlPackages;
-    [
-      ocamlPackages.ocaml
-      calendar
-      curses
-      gettext-stub
-      ocaml_libvirt
-    ]
-    ++ [ libxml2 ];
-
-  postPatch = ''
-    substituteInPlace ocaml-dep.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
-    substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
-    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
-  '';
-
-  meta = {
-    description = "Top-like utility for showing stats of virtualized domains";
-    homepage = "https://people.redhat.com/~rjones/virt-top/";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "virt-top";
-  };
-}
diff --git a/pkgs/applications/virtualization/virt-top/gettext-0.25.patch b/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
deleted file mode 100644
index 476dbf7d722c..000000000000
--- a/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/configure.ac.orig	2025-08-23 01:41:53
-+++ b/configure.ac	2025-08-23 01:42:14
-@@ -123,6 +123,7 @@
- 
- dnl Check for gettext.
- AM_GNU_GETTEXT([external])
-+AM_GNU_GETTEXT_VERSION([0.25])
- 
- dnl Write gettext modules for the programs.
- dnl http://www.le-gall.net/sylvain+violaine/documentation/ocaml-gettext/html/reference-manual/ch03s04.html
diff --git a/pkgs/by-name/vi/virt-top/gettext-0.25.patch b/pkgs/by-name/vi/virt-top/gettext-0.25.patch
new file mode 100644
index 000000000000..476dbf7d722c
--- /dev/null
+++ b/pkgs/by-name/vi/virt-top/gettext-0.25.patch
@@ -0,0 +1,10 @@
+--- a/configure.ac.orig	2025-08-23 01:41:53
++++ b/configure.ac	2025-08-23 01:42:14
+@@ -123,6 +123,7 @@
+ 
+ dnl Check for gettext.
+ AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.25])
+ 
+ dnl Write gettext modules for the programs.
+ dnl http://www.le-gall.net/sylvain+violaine/documentation/ocaml-gettext/html/reference-manual/ch03s04.html
diff --git a/pkgs/by-name/vi/virt-top/package.nix b/pkgs/by-name/vi/virt-top/package.nix
new file mode 100644
index 000000000000..a4de2b37517b
--- /dev/null
+++ b/pkgs/by-name/vi/virt-top/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  ocaml-ng,
+  autoreconfHook,
+  libxml2,
+  pkg-config,
+  getopt,
+  gettext,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+
+stdenv.mkDerivation rec {
+  pname = "virt-top";
+  version = "1.1.2";
+
+  src = fetchgit {
+    url = "git://git.annexia.org/virt-top.git";
+    rev = "v${version}";
+    hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
+  };
+
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    getopt
+    ocamlPackages.ocaml
+    ocamlPackages.findlib
+  ];
+  buildInputs =
+    with ocamlPackages;
+    [
+      ocamlPackages.ocaml
+      calendar
+      curses
+      gettext-stub
+      ocaml_libvirt
+    ]
+    ++ [ libxml2 ];
+
+  postPatch = ''
+    substituteInPlace ocaml-dep.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
+  '';
+
+  meta = {
+    description = "Top-like utility for showing stats of virtualized domains";
+    homepage = "https://people.redhat.com/~rjones/virt-top/";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "virt-top";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9365edebdace..e47b09622659 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9292,10 +9292,6 @@ with pkgs;
 
   gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
 
-  virt-top = callPackage ../applications/virtualization/virt-top {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   virtualbox = callPackage ../applications/virtualization/virtualbox {
     stdenv = stdenv_32bit;
 
