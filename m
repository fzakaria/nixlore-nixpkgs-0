From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gettext: fix cygwin build
Date: Fri, 02 Jan 2026 16:51:38 +0000
Message-ID: <476288.patch.906a8b9e5f35@nixpkgs.nixlore.dev>
In-Reply-To: <476288@nixpkgs.nixlore.dev>
References: <476288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476288/commits/906a8b9e5f35bb676783d8f00667409f7f6cafee
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gettext/default.nix | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 20edb670b8a0..8d1c548944fc 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -5,6 +5,7 @@
   libiconv,
   bashNonInteractive,
   updateAutotoolsGnuConfigScriptsHook,
+  gnulib,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -69,12 +70,22 @@ stdenv.mkDerivation rec {
     substituteInPlace gettext-tools/projects/GNOME/trigger --replace "/bin/pwd" pwd
     substituteInPlace gettext-tools/src/project-id --replace "/bin/pwd" pwd
   ''
-  + lib.optionalString stdenv.hostPlatform.isCygwin ''
-    sed -i -e "s/\(cldr_plurals_LDADD = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
-    sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
-  ''
   + lib.optionalString stdenv.hostPlatform.isMinGW ''
     sed -i "s/@GNULIB_CLOSE@/1/" */*/unistd.in.h
+  ''
+  + lib.optionalString stdenv.hostPlatform.isCygwin ''
+    for gnulib in \
+      ./libtextstyle/lib \
+      ./gettext-tools/libgettextpo \
+      ./gettext-tools/gnulib-lib \
+      ./gettext-runtime/libasprintf/gnulib-lib \
+      ./gettext-runtime/intl/gnulib-lib \
+      ./gettext-runtime/gnulib-lib
+    do
+      cd "$gnulib"
+      patch -p2 < ${gnulib.patches.memcpy-fix}
+      cd -
+    done
   '';
 
   strictDeps = true;
@@ -85,7 +96,7 @@ stdenv.mkDerivation rec {
     lib.optionals (!stdenv.hostPlatform.isMinGW) [
       bashNonInteractive
     ]
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isCygwin) [
+    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
       # HACK, see #10874 (and 14664)
       libiconv
     ];
