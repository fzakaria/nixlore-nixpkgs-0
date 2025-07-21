From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byzanz: fix build with gettext 0.25
Date: Mon, 21 Jul 2025 16:34:48 +0000
Message-ID: <427190.patch.f7624f3cf50d@nixpkgs.nixlore.dev>
In-Reply-To: <427190@nixpkgs.nixlore.dev>
References: <427190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427190/commits/f7624f3cf50d0af7f05b7bc3302b9f52b0c25adc
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am far from an autotools expert, but this does make the package
compile again. I cobbled this together from various workarounds posted
on <https://github.com/NixOS/nixpkgs/pull/405793>.
---
 pkgs/by-name/by/byzanz/gettext-0.25.patch | 13 +++++++++++++
 pkgs/by-name/by/byzanz/package.nix        | 11 ++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/by/byzanz/gettext-0.25.patch

diff --git a/pkgs/by-name/by/byzanz/gettext-0.25.patch b/pkgs/by-name/by/byzanz/gettext-0.25.patch
new file mode 100644
index 000000000000..7ac3ef843124
--- /dev/null
+++ b/pkgs/by-name/by/byzanz/gettext-0.25.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 620bb26..ce48364 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -29,6 +29,8 @@ AC_DEFINE_UNQUOTED([GETTEXT_PACKAGE], "$GETTEXT_PACKAGE",
+ AM_GLIB_GNU_GETTEXT
+ AM_GLIB_DEFINE_LOCALEDIR(GNOMELOCALEDIR)
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
+ 
+ AC_PROG_CC
+ AM_PROG_CC_C_O
diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index c12ea0e7777c..e0956297a69c 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -4,6 +4,7 @@
   fetchgit,
   wrapGAppsHook3,
   cairo,
+  gettext,
   glib,
   gnome-common,
   gst_all_1,
@@ -25,7 +26,10 @@ stdenv.mkDerivation {
     hash = "sha256-3DUwXCPBAmeCRlDkiPUgwNyBa6bCvC/TLguMCK3bo4E=";
   };
 
-  patches = [ ./add-amflags.patch ];
+  patches = [
+    ./add-amflags.patch
+    ./gettext-0.25.patch
+  ];
 
   preBuild = ''
     ./autogen.sh --prefix=$out
@@ -37,6 +41,11 @@ stdenv.mkDerivation {
     "-Wno-error=discarded-qualifiers"
   ];
 
+  preAutoreconf = ''
+    # error: possibly undefined macro: AM_NLS
+    cp ${gettext}/share/gettext/m4/nls.m4 macros/
+  '';
+
   nativeBuildInputs = [
     pkg-config
     intltool
