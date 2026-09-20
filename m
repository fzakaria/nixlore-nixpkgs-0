From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtool_1_5: move to by-name
Date: Sun, 20 Sep 2026 13:14:44 +0000
Message-ID: <565233.patch.186585a4341d@nixpkgs.nixlore.dev>
In-Reply-To: <565233@nixpkgs.nixlore.dev>
References: <565233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565233/commits/186585a4341deb84714c70fe14e02be554d03dde
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libtool_1_5/package.nix       | 50 +++++++++++++++++++
 .../tools/misc/libtool/default.nix            | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/li/libtool_1_5/package.nix
 delete mode 100644 pkgs/development/tools/misc/libtool/default.nix

diff --git a/pkgs/by-name/li/libtool_1_5/package.nix b/pkgs/by-name/li/libtool_1_5/package.nix
new file mode 100644
index 000000000000..7258279ff072
--- /dev/null
+++ b/pkgs/by-name/li/libtool_1_5/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  m4,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtool";
+  version = "1.5.26";
+
+  src = fetchurl {
+    url = "mirror://gnu/libtool/libtool-${finalAttrs.version}.tar.gz";
+    sha256 = "029ggq5kri1gjn6nfqmgw4w920gyfzscjjxbsxxidal5zqsawd8w";
+  };
+
+  nativeBuildInputs = [ m4 ];
+  buildInputs = [ perl ];
+
+  strictDeps = true;
+
+  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
+  # "fixed" path in generated files!
+  dontPatchShebangs = true;
+  dontFixLibtool = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Generic library support script";
+
+    longDescription = ''
+      GNU libtool is a generic library support script.  Libtool hides
+      the complexity of using shared libraries behind a consistent,
+      portable interface.
+
+      To use libtool, add the new generic library building commands to
+      your Makefile, Makefile.in, or Makefile.am.  See the
+      documentation for details.
+    '';
+
+    homepage = "https://www.gnu.org/software/libtool/";
+
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+
+    mainProgram = "libtool";
+  };
+})
diff --git a/pkgs/development/tools/misc/libtool/default.nix b/pkgs/development/tools/misc/libtool/default.nix
deleted file mode 100644
index 7258279ff072..000000000000
--- a/pkgs/development/tools/misc/libtool/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m4,
-  perl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libtool";
-  version = "1.5.26";
-
-  src = fetchurl {
-    url = "mirror://gnu/libtool/libtool-${finalAttrs.version}.tar.gz";
-    sha256 = "029ggq5kri1gjn6nfqmgw4w920gyfzscjjxbsxxidal5zqsawd8w";
-  };
-
-  nativeBuildInputs = [ m4 ];
-  buildInputs = [ perl ];
-
-  strictDeps = true;
-
-  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-  dontFixLibtool = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Generic library support script";
-
-    longDescription = ''
-      GNU libtool is a generic library support script.  Libtool hides
-      the complexity of using shared libraries behind a consistent,
-      portable interface.
-
-      To use libtool, add the new generic library building commands to
-      your Makefile, Makefile.in, or Makefile.am.  See the
-      documentation for details.
-    '';
-
-    homepage = "https://www.gnu.org/software/libtool/";
-
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-
-    mainProgram = "libtool";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a3c07f57a1a..adbb44d7bf80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5099,8 +5099,6 @@ with pkgs;
 
   libtool = libtool_2;
 
-  libtool_1_5 = callPackage ../development/tools/misc/libtool { };
-
   libtool_2 = callPackage ../development/tools/misc/libtool/libtool2.nix { };
 
   linuxkit = callPackage ../development/tools/misc/linuxkit {
