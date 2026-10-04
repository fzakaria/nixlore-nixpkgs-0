From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] php86: init at 8.6.0RC3
Date: Sun, 04 Oct 2026 22:07:37 +0000
Message-ID: <570303.patch.a330d06beb99@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/a330d06beb992cc128de1a952c4606948f9c1d1e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  4 +++
 pkgs/development/interpreters/php/default.nix | 16 +++++++++--
 .../interpreters/php/fix-paths-php86.patch    | 28 +++++++++++++++++++
 pkgs/development/interpreters/php/generic.nix |  5 +++-
 pkgs/top-level/all-packages.nix               |  4 +++
 5 files changed, 54 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/php/fix-paths-php86.patch

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 55d9076cc79d..ecc2306ffc45 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1488,6 +1488,10 @@ in
     inherit runTest;
     php = pkgs.php85;
   };
+  php86 = import ./php/default.nix {
+    inherit runTest;
+    php = pkgs.php86;
+  };
   phylactery = runTest ./web-apps/phylactery.nix;
   pict-rs = runTest ./pict-rs.nix;
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index c0c502767f99..1e9a96c61473 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  fetchurl,
   stdenv,
   llvmPackages,
   pcre2,
@@ -8,11 +9,15 @@
 
 let
   mkPhp =
-    { version, hash }:
+    {
+      version,
+      hash ? null,
+      phpSrc ? null,
+    }:
     let
       base = callPackage ./generic.nix {
         stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
-        inherit version hash;
+        inherit version hash phpSrc;
       };
     in
     base.withExtensions (
@@ -81,4 +86,11 @@ in
     version = "8.5.11";
     hash = "sha256-3JQHFqjHPlMcAHjuy5VdWV0yHsLMnUcUnPAInqbhj2Q=";
   };
+  php86 = mkPhp rec {
+    version = "8.6.0RC3";
+    phpSrc = fetchurl {
+      url = "https://downloads.php.net/~svpernova09/php-${version}.tar.xz";
+      hash = "sha256-Ex+Hoga92QwXjY5E6AJDrgwzPEzuhTH2PRyqms3YaWo=";
+    };
+  };
 }
diff --git a/pkgs/development/interpreters/php/fix-paths-php86.patch b/pkgs/development/interpreters/php/fix-paths-php86.patch
new file mode 100644
index 000000000000..af25165ac0b2
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-paths-php86.patch
@@ -0,0 +1,28 @@
+diff --git a/ext/gettext/config.m4 b/ext/gettext/config.m4
+index 6235658..93a8b96 100644
+--- a/ext/gettext/config.m4
++++ b/ext/gettext/config.m4
+@@ -4,9 +4,7 @@ PHP_ARG_WITH([gettext],
+     [Include GNU gettext support])])
+ 
+ if test "$PHP_GETTEXT" != "no"; then
+-  for i in $PHP_GETTEXT /usr/local /usr; do
+-    AS_IF([test -r $i/include/libintl.h], [GETTEXT_DIR=$i; break;])
+-  done
++  GETTEXT_DIR=$PHP_GETTEXT
+ 
+   AS_VAR_IF([GETTEXT_DIR],,
+     [AC_MSG_ERROR([Cannot locate header file libintl.h])])
+diff --git a/sapi/apache2handler/config.m4 b/sapi/apache2handler/config.m4
+index 3001a4d..7e1e6c3 100644
+--- a/sapi/apache2handler/config.m4
++++ b/sapi/apache2handler/config.m4
+@@ -77,7 +77,7 @@ if test "$PHP_APXS2" != "no"; then
+   AS_VERSION_COMPARE([$APACHE_VERSION], [2.4.0],
+     [AC_MSG_ERROR([Please note that Apache version >= 2.4 is required])])
+ 
+-  APXS_LIBEXECDIR='$(INSTALL_ROOT)'$($APXS -q LIBEXECDIR)
++  APXS_LIBEXECDIR="$prefix/modules"
+   if test -z $($APXS -q SYSCONFDIR) || test "$PHP_APACHE2_CONF" = "no"; then
+     INSTALL_IT="\$(mkinstalldirs) '$APXS_LIBEXECDIR' && \
+                  $APXS -S LIBEXECDIR='$APXS_LIBEXECDIR' \
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 664985ce0755..a1dcce92de39 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -360,9 +360,12 @@ let
             lib.optionals (lib.versionOlder version "8.4") [
               ./fix-paths-php7.patch
             ]
-            ++ lib.optionals (lib.versionAtLeast version "8.4") [
+            ++ lib.optionals (lib.versionAtLeast version "8.4" && lib.versionOlder version "8.6") [
               ./fix-paths-php84.patch
             ]
+            ++ lib.optionals (lib.versionAtLeast version "8.6") [
+              ./fix-paths-php86.patch
+            ]
             ++ extraPatches;
 
           separateDebugInfo = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0bec1864928..23d4d3372583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4400,6 +4400,7 @@ with pkgs;
     php83
     php84
     php85
+    php86
     ;
 
   # PHP Extensions and Packages
@@ -4415,6 +4416,9 @@ with pkgs;
   php85Extensions = recurseIntoAttrs php85.extensions;
   php85Packages = recurseIntoAttrs php85.packages;
 
+  php86Extensions = recurseIntoAttrs php86.extensions;
+  php86Packages = recurseIntoAttrs php86.packages;
+
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
   # When switching these sets, please update docs at ../../doc/languages-frameworks/python.md
