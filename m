From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rmlint: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:07 +0000
Message-ID: <529731.patch.a8a39fcfb348@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/a8a39fcfb3483f7a9df3cb38c4f2e9d9792fc272
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix         | 105 ++++++++++++++++++++
 pkgs/by-name/rm/rmlint/scons-nix-env.patch |  19 ++++
 pkgs/tools/misc/rmlint/default.nix         | 106 ---------------------
 pkgs/tools/misc/rmlint/scons-nix-env.patch |  19 ----
 pkgs/top-level/all-packages.nix            |   4 -
 5 files changed, 124 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/rm/rmlint/package.nix
 create mode 100644 pkgs/by-name/rm/rmlint/scons-nix-env.patch
 delete mode 100644 pkgs/tools/misc/rmlint/default.nix
 delete mode 100644 pkgs/tools/misc/rmlint/scons-nix-env.patch

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
new file mode 100644
index 000000000000..069ff9e2dab7
--- /dev/null
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  cairo,
+  elfutils,
+  fetchFromGitHub,
+  fetchpatch,
+  glib,
+  gobject-introspection,
+  gtksourceview3,
+  json-glib,
+  makeWrapper,
+  pango,
+  pkg-config,
+  polkit,
+  python3,
+  scons,
+  util-linux,
+  wrapGAppsHook3,
+  withGui ? false,
+}:
+
+assert withGui -> !stdenv.hostPlatform.isDarwin;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rmlint";
+  version = "2.10.2";
+
+  src = fetchFromGitHub {
+    owner = "sahib";
+    repo = "rmlint";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pOo1YfeqHUU6xyBRFbcj2lX1MHJ+a5Hi31BMC1nYZGo=";
+  };
+
+  patches = [
+    # pass through NIX_* environment variables to scons.
+    ./scons-nix-env.patch
+    # fixes https://github.com/sahib/rmlint/issues/664
+    (fetchpatch {
+      url = "https://github.com/sahib/rmlint/commit/f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch";
+      hash = "sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    python3.pkgs.sphinx
+    scons
+  ]
+  ++ lib.optionals withGui [
+    makeWrapper
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    util-linux
+  ]
+  ++ lib.optionals withGui [
+    cairo
+    gtksourceview3
+    pango
+    polkit
+    python3
+    python3.pkgs.pygobject3
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
+    elfutils
+  ];
+
+  prePatch = ''
+    # remove sources of nondeterminism
+    substituteInPlace lib/cmdline.c \
+      --replace "__DATE__" "\"Jan  1 1970\"" \
+      --replace "__TIME__" "\"00:00:00\""
+    substituteInPlace docs/SConscript \
+      --replace "gzip -c " "gzip -cn "
+  '';
+
+  # Otherwise tries to access /usr.
+  prefixKey = "--prefix=";
+
+  sconsFlags = lib.optionals (!withGui) [ "--without-gui" ];
+
+  # in GUI mode, this shells out to itself, and tries to import python modules
+  postInstall = lib.optionalString withGui ''
+    gappsWrapperArgs+=(--prefix PATH : "$out/bin")
+    gappsWrapperArgs+=(--prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${python3.pkgs.pygobject3}):$(toPythonPath ${python3.pkgs.pycairo})")
+  '';
+
+  meta = {
+    description = "Extremely fast tool to remove duplicates and other lint from your filesystem";
+    homepage = "https://rmlint.readthedocs.org";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      aaschmid
+      koral
+    ];
+    mainProgram = "rmlint";
+  };
+})
diff --git a/pkgs/by-name/rm/rmlint/scons-nix-env.patch b/pkgs/by-name/rm/rmlint/scons-nix-env.patch
new file mode 100644
index 000000000000..10ed5698be3a
--- /dev/null
+++ b/pkgs/by-name/rm/rmlint/scons-nix-env.patch
@@ -0,0 +1,19 @@
+scons does not use os environment by default:
+  https://scons.org/doc/2.1.0/HTML/scons-user/x1750.html
+
+nixpkgs' cc-wrapper on the other hand relies on various NIX_* variables
+to be passed through like NIX_CFLAGS_COMPILE_BEFORE.
+--- a/SConstruct
++++ b/SConstruct
+@@ -559,10 +559,7 @@ options = dict(
+     SHLINKCOMSTR=link_shared_library_message,
+     LINKCOMSTR=link_program_message,
+     PREFIX=GetOption('prefix'),
+-    ENV = dict([ (key, os.environ[key])
+-                 for key in os.environ
+-                 if key in ['PATH', 'TERM', 'HOME', 'PKG_CONFIG_PATH']
+-              ])
++    ENV = os.environ,
+ )
+ 
+ if ARGUMENTS.get('VERBOSE') == "1":
diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
deleted file mode 100644
index 3646164672bb..000000000000
--- a/pkgs/tools/misc/rmlint/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  cairo,
-  elfutils,
-  fetchFromGitHub,
-  fetchpatch,
-  glib,
-  gobject-introspection,
-  gtksourceview3,
-  json-glib,
-  makeWrapper,
-  pango,
-  pkg-config,
-  polkit,
-  python3,
-  scons,
-  sphinx,
-  util-linux,
-  wrapGAppsHook3,
-  withGui ? false,
-}:
-
-assert withGui -> !stdenv.hostPlatform.isDarwin;
-
-stdenv.mkDerivation rec {
-  pname = "rmlint";
-  version = "2.10.2";
-
-  src = fetchFromGitHub {
-    owner = "sahib";
-    repo = "rmlint";
-    rev = "v${version}";
-    sha256 = "sha256-pOo1YfeqHUU6xyBRFbcj2lX1MHJ+a5Hi31BMC1nYZGo=";
-  };
-
-  patches = [
-    # pass through NIX_* environment variables to scons.
-    ./scons-nix-env.patch
-    # fixes https://github.com/sahib/rmlint/issues/664
-    (fetchpatch {
-      url = "https://github.com/sahib/rmlint/commit/f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch";
-      hash = "sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    sphinx
-    scons
-  ]
-  ++ lib.optionals withGui [
-    makeWrapper
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    json-glib
-    util-linux
-  ]
-  ++ lib.optionals withGui [
-    cairo
-    gtksourceview3
-    pango
-    polkit
-    python3
-    python3.pkgs.pygobject3
-  ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
-    elfutils
-  ];
-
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
-
-  sconsFlags = lib.optionals (!withGui) [ "--without-gui" ];
-
-  # in GUI mode, this shells out to itself, and tries to import python modules
-  postInstall = lib.optionalString withGui ''
-    gappsWrapperArgs+=(--prefix PATH : "$out/bin")
-    gappsWrapperArgs+=(--prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${python3.pkgs.pygobject3}):$(toPythonPath ${python3.pkgs.pycairo})")
-  '';
-
-  meta = {
-    description = "Extremely fast tool to remove duplicates and other lint from your filesystem";
-    homepage = "https://rmlint.readthedocs.org";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      aaschmid
-      koral
-    ];
-    mainProgram = "rmlint";
-  };
-}
diff --git a/pkgs/tools/misc/rmlint/scons-nix-env.patch b/pkgs/tools/misc/rmlint/scons-nix-env.patch
deleted file mode 100644
index 10ed5698be3a..000000000000
--- a/pkgs/tools/misc/rmlint/scons-nix-env.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-scons does not use os environment by default:
-  https://scons.org/doc/2.1.0/HTML/scons-user/x1750.html
-
-nixpkgs' cc-wrapper on the other hand relies on various NIX_* variables
-to be passed through like NIX_CFLAGS_COMPILE_BEFORE.
---- a/SConstruct
-+++ b/SConstruct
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c0c1ace4016..e5dbf81836bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2963,10 +2963,6 @@ with pkgs;
 
   rmate = rubyPackages.rmate;
 
-  rmlint = callPackage ../tools/misc/rmlint {
-    inherit (python3Packages) sphinx;
-  };
-
   rpatool = with python3Packages; toPythonApplication rpatool;
 
   rpm = callPackage ../tools/package-management/rpm {
