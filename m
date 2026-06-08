From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mldonkey: migrate to by-name
Date: Mon, 08 Jun 2026 15:32:38 +0000
Message-ID: <529568.patch.2eaf7e14b5cf@nixpkgs.nixlore.dev>
In-Reply-To: <529568@nixpkgs.nixlore.dev>
References: <529568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529568/commits/2eaf7e14b5cf542483e64cc038662b07c5ba4cba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../networking/p2p/mldonkey/default.nix       | 77 -------------------
 .../p2p/mldonkey/gettext-0.25.patch           | 14 ----
 pkgs/by-name/ml/mldonkey/gettext-0.25.patch   | 14 ++++
 pkgs/by-name/ml/mldonkey/package.nix          | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 91 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/mldonkey/default.nix
 delete mode 100644 pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
 create mode 100644 pkgs/by-name/ml/mldonkey/gettext-0.25.patch
 create mode 100644 pkgs/by-name/ml/mldonkey/package.nix

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
deleted file mode 100644
index 310f4ff1c874..000000000000
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoconf-archive,
-  ocaml-ng,
-  pkg-config,
-  zlib,
-}:
-
-let
-ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mldonkey";
-  version = "3.2.1";
-
-  src = fetchFromGitHub {
-    owner = "ygrek";
-    repo = "mldonkey";
-    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
-  };
-
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace config/Makefile.in \
-      --replace-fail '+camlp4' '${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4'
-  '';
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    ocamlPackages.camlp4
-    ocamlPackages.findlib
-    ocamlPackages.ocaml
-    pkg-config
-  ];
-
-  buildInputs = [
-    ocamlPackages.num
-    zlib
-  ];
-
-  preAutoreconf = ''
-    cd config
-  '';
-
-  postAutoreconf = ''
-    cd ..
-  '';
-
-  env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -DPROTOTYPES=1";
-  }
-  # https://github.com/ygrek/mldonkey/issues/117
-  // lib.optionalAttrs stdenv.cc.isClang {
-    CXXFLAGS = "-std=c++98";
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-liconv";
-  };
-
-  meta = {
-    description = "Client for many p2p networks, with multiple frontends";
-    homepage = "https://github.com/ygrek/mldonkey";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch b/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
deleted file mode 100644
index 1c4e6381ed54..000000000000
--- a/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/config/configure.in b/config/configure.in
-index f2dd838b..e1b5ed47 100644
---- a/config/configure.in
-+++ b/config/configure.in
-@@ -10,6 +10,9 @@ AC_CONFIG_SRCDIR([Makefile.config.in])
- AC_CONFIG_HEADER(config.h)
- AC_CONFIG_MACRO_DIR([m4])
- 
-+AM_GNU_GETTEXT_VERSION([0.25])
-+AM_GNU_GETTEXT([external])
-+
- CONFIGURE_RUN=yes
- CONFIGURE_ARGUMENTS=$ac_configure_args
- echo "Arguments to configure: $CONFIGURE_ARGUMENTS"
diff --git a/pkgs/by-name/ml/mldonkey/gettext-0.25.patch b/pkgs/by-name/ml/mldonkey/gettext-0.25.patch
new file mode 100644
index 000000000000..1c4e6381ed54
--- /dev/null
+++ b/pkgs/by-name/ml/mldonkey/gettext-0.25.patch
@@ -0,0 +1,14 @@
+diff --git a/config/configure.in b/config/configure.in
+index f2dd838b..e1b5ed47 100644
+--- a/config/configure.in
++++ b/config/configure.in
+@@ -10,6 +10,9 @@ AC_CONFIG_SRCDIR([Makefile.config.in])
+ AC_CONFIG_HEADER(config.h)
+ AC_CONFIG_MACRO_DIR([m4])
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ CONFIGURE_RUN=yes
+ CONFIGURE_ARGUMENTS=$ac_configure_args
+ echo "Arguments to configure: $CONFIGURE_ARGUMENTS"
diff --git a/pkgs/by-name/ml/mldonkey/package.nix b/pkgs/by-name/ml/mldonkey/package.nix
new file mode 100644
index 000000000000..29a7cfb6a507
--- /dev/null
+++ b/pkgs/by-name/ml/mldonkey/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  ocaml-ng,
+  pkg-config,
+  zlib,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mldonkey";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ygrek";
+    repo = "mldonkey";
+    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
+  };
+
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace config/Makefile.in \
+      --replace-fail '+camlp4' '${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    ocamlPackages.camlp4
+    ocamlPackages.findlib
+    ocamlPackages.ocaml
+    pkg-config
+  ];
+
+  buildInputs = [
+    ocamlPackages.num
+    zlib
+  ];
+
+  preAutoreconf = ''
+    cd config
+  '';
+
+  postAutoreconf = ''
+    cd ..
+  '';
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -DPROTOTYPES=1";
+  }
+  # https://github.com/ygrek/mldonkey/issues/117
+  // lib.optionalAttrs stdenv.cc.isClang {
+    CXXFLAGS = "-std=c++98";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-liconv";
+  };
+
+  meta = {
+    description = "Client for many p2p networks, with multiple frontends";
+    homepage = "https://github.com/ygrek/mldonkey";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b654444271a5..bf4dad635085 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9390,8 +9390,6 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
-  mldonkey = callPackage ../applications/networking/p2p/mldonkey { };
-
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
   };
