From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Thu, 05 Nov 2026 08:09:08 +0000
Message-ID: <583508.patch.b000d4fcb5e8@nixpkgs.nixlore.dev>
In-Reply-To: <583508@nixpkgs.nixlore.dev>
References: <583508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508/commits/b000d4fcb5e89a7bfc6f28c0ce9e99d03aab7a29
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode with GLM-5.3-Flash
---
 pkgs/by-name/rm/rmlint/package.nix         | 48 ++++++++++------------
 pkgs/by-name/rm/rmlint/scons-nix-env.patch | 36 ++++++++--------
 2 files changed, 41 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index 069ff9e2dab7..a10aa1d3d73b 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -4,15 +4,13 @@
   cairo,
   elfutils,
   fetchFromGitHub,
-  fetchpatch,
   glib,
   gobject-introspection,
-  gtksourceview3,
+  gtksourceview4,
   json-glib,
   makeWrapper,
   pango,
   pkg-config,
-  polkit,
   python3,
   scons,
   util-linux,
@@ -24,23 +22,18 @@ assert withGui -> !stdenv.hostPlatform.isDarwin;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmlint";
-  version = "2.10.2";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "sahib";
     repo = "rmlint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pOo1YfeqHUU6xyBRFbcj2lX1MHJ+a5Hi31BMC1nYZGo=";
+    hash = "sha256-U6D11BWKP5kK2UXhnD0hiflTTb7qKjSpJwYQt0U+i3Q=";
   };
 
   patches = [
     # pass through NIX_* environment variables to scons.
     ./scons-nix-env.patch
-    # fixes https://github.com/sahib/rmlint/issues/664
-    (fetchpatch {
-      url = "https://github.com/sahib/rmlint/commit/f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch";
-      hash = "sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -52,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     wrapGAppsHook3
     gobject-introspection
+    python3.pkgs.build
+    python3.pkgs.installer
+    python3.pkgs.setuptools
   ];
 
   buildInputs = [
@@ -61,34 +57,34 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withGui [
     cairo
-    gtksourceview3
+    gtksourceview4
     pango
-    polkit
     python3
     python3.pkgs.pygobject3
+    python3.pkgs.colorlog
+    python3.pkgs.parsedatetime
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
     elfutils
   ];
 
-  prePatch = ''
-    # remove sources of nondeterminism
-    substituteInPlace lib/cmdline.c \
-      --replace "__DATE__" "\"Jan  1 1970\"" \
-      --replace "__TIME__" "\"00:00:00\""
-    substituteInPlace docs/SConscript \
-      --replace "gzip -c " "gzip -cn "
-  '';
-
-  # Otherwise tries to access /usr.
-  prefixKey = "--prefix=";
+  # Otherwise the install would use upstream's default prefix /usr/local.
+  prefixKey = "PREFIX=";
 
-  sconsFlags = lib.optionals (!withGui) [ "--without-gui" ];
+  sconsFlags =
+    lib.optionals (!withGui) [ "--without-gui" ]
+    ++ lib.optionals withGui [ "--allow-externally-managed" ];
 
   # in GUI mode, this shells out to itself, and tries to import python modules
   postInstall = lib.optionalString withGui ''
-    gappsWrapperArgs+=(--prefix PATH : "$out/bin")
-    gappsWrapperArgs+=(--prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${python3.pkgs.pygobject3}):$(toPythonPath ${python3.pkgs.pycairo})")
+    gappsWrapperArgs+=(
+      --prefix PATH : "$out/bin"
+      --prefix PYTHONPATH : "$(toPythonPath $out)"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.pygobject3})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.pycairo})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.colorlog})"
+      --prefix PYTHONPATH : "$(toPythonPath ${python3.pkgs.parsedatetime})"
+    )
   '';
 
   meta = {
diff --git a/pkgs/by-name/rm/rmlint/scons-nix-env.patch b/pkgs/by-name/rm/rmlint/scons-nix-env.patch
index 10ed5698be3a..40ec666077be 100644
--- a/pkgs/by-name/rm/rmlint/scons-nix-env.patch
+++ b/pkgs/by-name/rm/rmlint/scons-nix-env.patch
@@ -1,19 +1,21 @@
-scons does not use os environment by default:
-  https://scons.org/doc/2.1.0/HTML/scons-user/x1750.html
-
-nixpkgs' cc-wrapper on the other hand relies on various NIX_* variables
-to be passed through like NIX_CFLAGS_COMPILE_BEFORE.
 --- a/SConstruct
 +++ b/SConstruct
-@@ -559,10 +559,7 @@ options = dict(
-     SHLINKCOMSTR=link_shared_library_message,
-     LINKCOMSTR=link_program_message,
-     PREFIX=GetOption('prefix'),
--    ENV = dict([ (key, os.environ[key])
--                 for key in os.environ
--                 if key in ['PATH', 'TERM', 'HOME', 'PKG_CONFIG_PATH']
--              ])
-+    ENV = os.environ,
- )
- 
- if ARGUMENTS.get('VERBOSE') == "1":
+@@ -187,13 +187,14 @@
+     'SHLINKCOMSTR': link_shared_library_message,
+     'LINKCOMSTR': link_program_message,
+     'ENV': {
+         key: os.environ[key]
+-        for key in ('PATH', 'TERM', 'HOME',
+-                    'PKG_CONFIG_PATH', 'PKG_CONFIG_LIBDIR', 'PKG_CONFIG_SYSROOT_DIR',
+-                    'CPATH', 'C_INCLUDE_PATH', 'LIBRARY_PATH',
+-                    'SOURCE_DATE_EPOCH')
+-        if key in os.environ
++        for key in os.environ
++        # pass through NIX_* environment variables for nixpkgs' cc-wrapper.
++        if key in ('PATH', 'TERM', 'HOME',
++                   'PKG_CONFIG_PATH', 'PKG_CONFIG_LIBDIR', 'PKG_CONFIG_SYSROOT_DIR',
++                   'CPATH', 'C_INCLUDE_PATH', 'LIBRARY_PATH',
++                   'SOURCE_DATE_EPOCH') or key.startswith('NIX_')
+     } | {'TZ': 'UTC', 'LANG': 'C.UTF-8', 'LC_ALL': 'C.UTF-8'},
+ }
+ 
\ No newline at end of file
