From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: update patches for tree-sitter 0.26 compatibility
Date: Fri, 24 Apr 2026 13:58:26 +0000
Message-ID: <513084.patch.b2d91e208ccc@nixpkgs.nixlore.dev>
In-Reply-To: <513084@nixpkgs.nixlore.dev>
References: <513084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513084/commits/b2d91e208ccc54e76fe443370ccd15deb052f758
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored patch fixing build issue is replaced by fetching from
Gentoo.  In addition, another patch from Gentoo is added to fix the
runtime issue.
---
 .../applications/editors/emacs/make-emacs.nix |  3 -
 pkgs/applications/editors/emacs/sources.nix   | 13 ++++-
 .../editors/emacs/tree-sitter-0.26.patch      | 56 -------------------
 3 files changed, 10 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/tree-sitter-0.26.patch

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 48474bc4b7cd..c4373316be26 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -252,13 +252,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     pkg-config
-  ]
-  ++ lib.optionals (variant == "macport") [
     texinfo
   ]
   ++ lib.optionals srcRepo [
     autoreconfHook
-    texinfo
   ]
   ++ lib.optionals (withPgtk || withX && (withGTK3 || withXwidgets)) [ wrapGAppsHook3 ];
 
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 47af77ac4703..becbd58af1e9 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -121,9 +121,16 @@ in
         name = "inhibit-lexical-cookie-warning-67916.patch";
         path = ./inhibit-lexical-cookie-warning-67916-30.patch;
       })
-      # tree-sitter 0.26 compatibility fix, from FreeBSD
-      # https://cgit.freebsd.org/ports/plain/editors/emacs/files/patch-src_treesit.c
-      ./tree-sitter-0.26.patch
+      (fetchpatch {
+        # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/970856
+        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/01_all_treesit-0.26.patch?id=d0f47979806d9be5a190fdb4ffa1bde439b2d616";
+        hash = "sha256-3pWeRxjAhr3ntBR3xDhoDUZDjU6xICU23NUpb/Vl6R4=";
+      })
+      (fetchpatch {
+        # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/971731
+        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/02_all_ts-query-pred.patch?id=86190bf195b3e17108372d8ad89eb57037180dd2";
+        hash = "sha256-0GPyfKLSaB09a8hamrSf6lx4Qk8Big4AKMOivkN1wEM=";
+      })
     ];
   });
 
diff --git a/pkgs/applications/editors/emacs/tree-sitter-0.26.patch b/pkgs/applications/editors/emacs/tree-sitter-0.26.patch
deleted file mode 100644
index fe3b9ee8db3b..000000000000
--- a/pkgs/applications/editors/emacs/tree-sitter-0.26.patch
+++ /dev/null
@@ -1,56 +0,0 @@
---- a/src/treesit.c
-+++ b/src/treesit.c
-@@ -34,7 +34,7 @@ along with GNU Emacs.  If not, see <https://www.gnu.or
- # include "w32common.h"
- 
- /* In alphabetical order.  */
--#undef ts_language_version
-+#undef ts_language_abi_version
- #undef ts_node_child
- #undef ts_node_child_by_field_name
- #undef ts_node_child_count
-@@ -89,7 +89,7 @@ along with GNU Emacs.  If not, see <https://www.gnu.or
- #undef ts_tree_get_changed_ranges
- #undef ts_tree_root_node
- 
--DEF_DLL_FN (uint32_t, ts_language_version, (const TSLanguage *));
-+DEF_DLL_FN (uint32_t, ts_language_abi_version, (const TSLanguage *));
- DEF_DLL_FN (TSNode, ts_node_child, (TSNode, uint32_t));
- DEF_DLL_FN (TSNode, ts_node_child_by_field_name,
- 	    (TSNode, const char *, uint32_t));
-@@ -166,7 +166,7 @@ init_treesit_functions (void)
-   if (!library)
-     return false;
- 
--  LOAD_DLL_FN (library, ts_language_version);
-+  LOAD_DLL_FN (library, ts_language_abi_version);
-   LOAD_DLL_FN (library, ts_node_child);
-   LOAD_DLL_FN (library, ts_node_child_by_field_name);
-   LOAD_DLL_FN (library, ts_node_child_count);
-@@ -224,7 +224,7 @@ init_treesit_functions (void)
-   return true;
- }
- 
--#define ts_language_version fn_ts_language_version
-+#define ts_language_abi_version fn_ts_language_abi_version
- #define ts_node_child fn_ts_node_child
- #define ts_node_child_by_field_name fn_ts_node_child_by_field_name
- #define ts_node_child_count fn_ts_node_child_count
-@@ -746,7 +746,7 @@ treesit_load_language (Lisp_Object language_symbol,
-     {
-       *signal_symbol = Qtreesit_load_language_error;
-       *signal_data = list2 (Qversion_mismatch,
--			    make_fixnum (ts_language_version (lang)));
-+			    make_fixnum (ts_language_abi_version (lang)));
-       return NULL;
-     }
-   return lang;
-@@ -817,7 +817,7 @@ Return nil if a grammar library for LANGUAGE is not av
- 						       &signal_data);
-       if (ts_language == NULL)
- 	return Qnil;
--      uint32_t version =  ts_language_version (ts_language);
-+      uint32_t version =  ts_language_abi_version (ts_language);
-       return make_fixnum((ptrdiff_t) version);
-     }
- }
\ No newline at end of file
