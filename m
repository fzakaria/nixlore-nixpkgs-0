From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] highlight: migrate to by-name
Date: Fri, 12 Jun 2026 14:52:10 +0000
Message-ID: <531052.patch.215c1dafefae@nixpkgs.nixlore.dev>
In-Reply-To: <531052@nixpkgs.nixlore.dev>
References: <531052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531052/commits/215c1dafefae4f08e30ae8938e6b188542c66471
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/hi/highlight/package.nix | 87 +++++++++++++++++++++++++++
 pkgs/tools/text/highlight/default.nix | 87 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 87 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/hi/highlight/package.nix
 delete mode 100644 pkgs/tools/text/highlight/default.nix

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
new file mode 100644
index 000000000000..2477c463523e
--- /dev/null
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  getopt,
+  lua,
+  boost,
+  libxcrypt,
+  pkg-config,
+  swig,
+  perl,
+  gcc,
+}:
+
+let
+  self = stdenv.mkDerivation (finalAttrs: {
+    pname = "highlight";
+    version = "4.20";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitLab {
+      owner = "saalen";
+      repo = "highlight";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
+    };
+
+    enableParallelBuilding = true;
+
+    nativeBuildInputs = [
+      pkg-config
+      swig
+      perl
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin gcc;
+
+    buildInputs = [
+      getopt
+      lua
+      boost
+      libxcrypt
+    ];
+
+    postPatch = ''
+      substituteInPlace src/makefile \
+        --replace "shell pkg-config" "shell $PKG_CONFIG"
+      substituteInPlace makefile \
+        --replace 'gzip' 'gzip -n'
+    ''
+    + lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace src/makefile \
+          --replace 'CXX=g++' 'CXX=clang++'
+    '';
+
+    preConfigure = ''
+      makeFlags="PREFIX=$out conf_dir=$out/etc/highlight/ CXX=$CXX AR=$AR"
+    '';
+
+    # This has to happen _before_ the main build because it does a
+    # `make clean' for some reason.
+    preBuild = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      make -C extras/swig $makeFlags perl
+    '';
+
+    postCheck = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      perl -Iextras/swig extras/swig/testmod.pl
+    '';
+
+    preInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      mkdir -p $out/${perl.libPrefix}
+      install -m644 extras/swig/highlight.{so,pm} $out/${perl.libPrefix}
+      make -C extras/swig clean # Clean up intermediate files.
+    '';
+
+    meta = {
+      description = "Source code highlighting tool";
+      mainProgram = "highlight";
+      homepage = "http://www.andre-simon.de/doku/highlight/en/highlight.php";
+      platforms = lib.platforms.unix;
+      maintainers = [ ];
+    };
+  });
+
+in
+if stdenv.hostPlatform.isDarwin then self else perl.pkgs.toPerlModule self
diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
deleted file mode 100644
index 2477c463523e..000000000000
--- a/pkgs/tools/text/highlight/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  getopt,
-  lua,
-  boost,
-  libxcrypt,
-  pkg-config,
-  swig,
-  perl,
-  gcc,
-}:
-
-let
-  self = stdenv.mkDerivation (finalAttrs: {
-    pname = "highlight";
-    version = "4.20";
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    src = fetchFromGitLab {
-      owner = "saalen";
-      repo = "highlight";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
-    };
-
-    enableParallelBuilding = true;
-
-    nativeBuildInputs = [
-      pkg-config
-      swig
-      perl
-    ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin gcc;
-
-    buildInputs = [
-      getopt
-      lua
-      boost
-      libxcrypt
-    ];
-
-    postPatch = ''
-      substituteInPlace src/makefile \
-        --replace "shell pkg-config" "shell $PKG_CONFIG"
-      substituteInPlace makefile \
-        --replace 'gzip' 'gzip -n'
-    ''
-    + lib.optionalString stdenv.cc.isClang ''
-      substituteInPlace src/makefile \
-          --replace 'CXX=g++' 'CXX=clang++'
-    '';
-
-    preConfigure = ''
-      makeFlags="PREFIX=$out conf_dir=$out/etc/highlight/ CXX=$CXX AR=$AR"
-    '';
-
-    # This has to happen _before_ the main build because it does a
-    # `make clean' for some reason.
-    preBuild = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      make -C extras/swig $makeFlags perl
-    '';
-
-    postCheck = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      perl -Iextras/swig extras/swig/testmod.pl
-    '';
-
-    preInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      mkdir -p $out/${perl.libPrefix}
-      install -m644 extras/swig/highlight.{so,pm} $out/${perl.libPrefix}
-      make -C extras/swig clean # Clean up intermediate files.
-    '';
-
-    meta = {
-      description = "Source code highlighting tool";
-      mainProgram = "highlight";
-      homepage = "http://www.andre-simon.de/doku/highlight/en/highlight.php";
-      platforms = lib.platforms.unix;
-      maintainers = [ ];
-    };
-  });
-
-in
-if stdenv.hostPlatform.isDarwin then self else perl.pkgs.toPerlModule self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa5e4b4055c4..304a394b3062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2223,8 +2223,6 @@ with pkgs;
     threadsafe = true;
   };
 
-  highlight = callPackage ../tools/text/highlight { };
-
   host = bind.host;
 
   hpccm = with python3Packages; toPythonApplication hpccm;
