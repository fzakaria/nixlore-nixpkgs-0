From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uim: 1.9.6 -> 1.9.9
Date: Thu, 15 Oct 2026 12:02:44 +0000
Message-ID: <574426.patch.bfff1f7561bb@nixpkgs.nixlore.dev>
In-Reply-To: <574426@nixpkgs.nixlore.dev>
References: <574426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574426/commits/bfff1f7561bb8877ae42444098e5dc314333366c
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uim/data-hook.patch | 26 +++-----------------------
 pkgs/by-name/ui/uim/package.nix     |  8 ++------
 2 files changed, 5 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ui/uim/data-hook.patch b/pkgs/by-name/ui/uim/data-hook.patch
index 9ae83b4f291b..a8b213ed3e58 100644
--- a/pkgs/by-name/ui/uim/data-hook.patch
+++ b/pkgs/by-name/ui/uim/data-hook.patch
@@ -1,28 +1,8 @@
-diff --git a/gtk2/immodule/Makefile.am b/gtk2/immodule/Makefile.am
-index d219a5a4b0..331e127122 100644
---- a/gtk2/immodule/Makefile.am
-+++ b/gtk2/immodule/Makefile.am
-@@ -37,6 +37,7 @@
- GTK_RC_GET_IMMODULE_FILE = $(top_builddir)/gtk2/immodule/gtk-rc-get-immodule-file
- QUERY_COMMAND = gtk-query-immodules-2.0
- 
-+if FALSE
- install-data-hook: gtk-rc-get-immodule-file
- 	if test -z $(DESTDIR); then \
- 	  if test $(libdir) = $(GTK_LIBDIR); then \
-@@ -82,6 +83,7 @@
- 	    fi \
- 	  fi \
- 	fi
-+endif
- else
- install-data-hook:
- 
 diff --git a/gtk3/immodule/Makefile.am b/gtk3/immodule/Makefile.am
-index de58b88916..d519b03b1d 100644
+index 2ad0f7f4..e9893102 100644
 --- a/gtk3/immodule/Makefile.am
 +++ b/gtk3/immodule/Makefile.am
-@@ -39,6 +39,7 @@
+@@ -44,6 +44,7 @@ IM_UIM_SOURCES = \
  
  QUERY_COMMAND = gtk-query-immodules-3.0
  
@@ -30,7 +10,7 @@ index de58b88916..d519b03b1d 100644
  install-data-hook:
  	if test -z $(DESTDIR); then \
  	  if test $(libdir) = $(GTK3_LIBDIR); then \
-@@ -74,6 +75,7 @@
+@@ -79,6 +80,7 @@ uninstall-hook:
  	    fi \
  	  fi \
  	fi
diff --git a/pkgs/by-name/ui/uim/package.nix b/pkgs/by-name/ui/uim/package.nix
index 897ae44d915e..d6aa92ba7f4c 100644
--- a/pkgs/by-name/ui/uim/package.nix
+++ b/pkgs/by-name/ui/uim/package.nix
@@ -18,8 +18,6 @@
   withAnthy ? true,
   anthy,
   withGtk ? true,
-  withGtk2 ? withGtk,
-  gtk2,
   withGtk3 ? withGtk,
   gtk3,
   # Was never enabled in the history of this package and is not needed by any
@@ -43,12 +41,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.9.6";
+  version = "1.9.9";
   pname = "uim";
 
   src = fetchurl {
     url = "https://github.com/uim/uim/releases/download/${finalAttrs.version}/uim-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Z/Dl+kKSpTPtxvmLhC32DFMaic+C0DNqThq3IgKrjIM=";
+    hash = "sha256-Vkv1pFRMyaBbVRinj/yAWvMd0FgD1r2XO9sQ5xIVzVY=";
     meta = {
       homepage = "https://github.com/uim/uim/";
     };
@@ -76,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     expat
   ]
   ++ lib.optional withAnthy anthy
-  ++ lib.optional withGtk2 gtk2
   ++ lib.optional withGtk3 gtk3
   ++ lib.optionals withQt5 [
     qt5.qtbase
@@ -112,7 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-expat=${expat.dev}"
   ]
   ++ lib.optional withAnthy "--with-anthy-utf8"
-  ++ lib.optional withGtk2 "--with-gtk2"
   ++ lib.optional withGtk3 "--with-gtk3"
   ++ lib.optionals withQt5 [
     "--with-qt5"
