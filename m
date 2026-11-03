From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] sane-backends: fix search paths for backends + config
Date: Tue, 03 Nov 2026 15:15:44 +0000
Message-ID: <582714.patch.17fd4dc01c9a@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714/commits/17fd4dc01c9a1202ea6d0f58618288ad71757d67
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/sane/backends/default.nix        |  3 +++
 .../graphics/sane/backends/paths.patch        | 26 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/graphics/sane/backends/paths.patch

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 05f67e51cd2a..61cfc8563ef9 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -76,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/sane-project/backends/-/commit/ebd4d82bd7a6b8c57870dbfb492e4c186cf584d8.patch";
       hash = "sha256-vHtv+OMA0f9JR1ReshTg8IOgcZf7cnV7chitRBBCAg4=";
     })
+
+    # search /run/current-system for backends and /etc/sane.d for config
+    ./paths.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/applications/graphics/sane/backends/paths.patch b/pkgs/applications/graphics/sane/backends/paths.patch
new file mode 100644
index 000000000000..46d94d8ea69f
--- /dev/null
+++ b/pkgs/applications/graphics/sane/backends/paths.patch
@@ -0,0 +1,26 @@
+diff --git a/backend/Makefile.am b/backend/Makefile.am
+index 4bf4e6f54..506483bb4 100644
+--- a/backend/Makefile.am
++++ b/backend/Makefile.am
+@@ -5,7 +5,7 @@
+ ##  This file is part of the "Sane" build infra-structure.  See
+ ##  included LICENSE file for license information.
+ 
+-AM_CPPFLAGS += -I. -I$(srcdir) -I$(top_builddir)/include -I$(top_srcdir)/include $(USB_CFLAGS) -DLIBDIR="\"$(libdir)/sane\""
++AM_CPPFLAGS += -I. -I$(srcdir) -I$(top_builddir)/include -I$(top_srcdir)/include $(USB_CFLAGS) -DLIBDIR="\"$(libdir)/sane:/run/current-system/sw/lib/sane\""
+ 
+ AM_LDFLAGS += $(STRICT_LDFLAGS)
+ # The -rpath option is added because we are creating _LTLIBRARIES based
+diff --git a/sanei/sanei_config.c b/sanei/sanei_config.c
+index fc883eee5..4ebac328d 100644
+--- a/sanei/sanei_config.c
++++ b/sanei/sanei_config.c
+@@ -65,7 +65,7 @@
+ # define PATH_SEP	'/'
+ #endif
+ 
+-#define DEFAULT_DIRS	"." DIR_SEP STRINGIFY(PATH_SANE_CONFIG_DIR)
++#define DEFAULT_DIRS	"." DIR_SEP "/etc/sane.d" DIR_SEP STRINGIFY(PATH_SANE_CONFIG_DIR)
+ 
+ #ifdef __BEOS__
+ #include <FindDirectory.h>
