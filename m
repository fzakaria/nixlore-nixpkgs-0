From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix build for Emacs 30 withNS on darwin
Date: Sun, 07 Jun 2026 23:37:27 +0000
Message-ID: <529324.patch.f9a93cfea452@nixpkgs.nixlore.dev>
In-Reply-To: <529324@nixpkgs.nixlore.dev>
References: <529324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529324/commits/f9a93cfea452c1d22df86b7f064285f54d392c06
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 04b2b5057bc33fa78cfc19a7fb414d84a622384d (#528448), we changed
emacs.src from release tarballs to git source, which made Emacs 30
withNS on darwin fail to build due to an upstream Emacs bug#79879[1].
This patch backports upstream fix[2] (actually, I think it is more of
a workaround) to Emacs 30 on darwin to make it build again.

Some details about the bug:

Emacs 30 configure.ac adds "--std=c99" to compile Objective-C files if
the compiler by default does not support C99.  New autoconf, such as
2.73, defaults[3] to C23.  As a result, Objective-C files are compiled
with flags like this "clang --std=gnu23 ... --std=c99 nsfns.m", which
can be seen by passing "V=1" to `make`.  So the build fails.

I think the upstream fix[2] is more of a workaround because when they
check if the compiler by default supports C99, they are checking
against `gcc` instead of `clang` which is actually used to build
Objective-C files.  The fact that they are checking `gcc` can be see
in config.log.  I have verified that `clang` by default supports C99
so if they are checking correctly against `clang`, Emacs 30 withNS can
be built on darwin without any patch.

[1]: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79879
[2]: https://cgit.git.savannah.gnu.org/cgit/emacs.git/commit/?id=85f2bf2bc7ba0a6557e992601658530f562e00d2
[3]: https://lists.gnu.org/archive/html/autoconf/2026-03/msg00060.html
---
 pkgs/applications/editors/emacs/default.nix |  8 +++-
 pkgs/applications/editors/emacs/sources.nix | 52 ++++++++++++---------
 2 files changed, 37 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 2c7253ffb7b7..009e14986158 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -1,4 +1,8 @@
-{ lib, pkgs }:
+{
+  lib,
+  pkgs,
+  stdenv,
+}:
 
 lib.makeScope pkgs.newScope (
   self:
@@ -10,7 +14,7 @@ lib.makeScope pkgs.newScope (
   in
   {
     sources = import ./sources.nix {
-      inherit lib;
+      inherit lib stdenv;
       inherit (pkgs)
         fetchFromGitHub
         fetchgit
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 1e00137cb90c..070424393b5e 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   fetchgit,
+  stdenv,
 }:
 
 let
@@ -119,27 +120,36 @@ in
     variant = "mainline";
     rev = "emacs-30.2";
     hash = "sha256-3Lfb3HqdlXqSnwJfxe7npa4GGR9djldy8bKRpkQCdSA=";
-    patches = fetchpatch: [
-      (fetchpatch {
-        name = "fix-off-by-one-mistake-80851-CVE-2026-6861.patch";
-        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8f535370b9efbc91673b20c6987a5cae4f6dc562";
-        hash = "sha256-ny44eIi8DUa9pQhVGzhGz4H6FXU4+ki86SITLXhkwpw=";
-      })
-      (builtins.path {
-        name = "inhibit-lexical-cookie-warning-67916.patch";
-        path = ./inhibit-lexical-cookie-warning-67916-30.patch;
-      })
-      (fetchpatch {
-        # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/970856
-        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/01_all_treesit-0.26.patch?id=d0f47979806d9be5a190fdb4ffa1bde439b2d616";
-        hash = "sha256-3pWeRxjAhr3ntBR3xDhoDUZDjU6xICU23NUpb/Vl6R4=";
-      })
-      (fetchpatch {
-        # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/971731
-        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/02_all_ts-query-pred.patch?id=86190bf195b3e17108372d8ad89eb57037180dd2";
-        hash = "sha256-0GPyfKLSaB09a8hamrSf6lx4Qk8Big4AKMOivkN1wEM=";
-      })
-    ];
+    patches =
+      fetchpatch:
+      [
+        (fetchpatch {
+          name = "fix-off-by-one-mistake-80851-CVE-2026-6861.patch";
+          url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8f535370b9efbc91673b20c6987a5cae4f6dc562";
+          hash = "sha256-ny44eIi8DUa9pQhVGzhGz4H6FXU4+ki86SITLXhkwpw=";
+        })
+        (builtins.path {
+          name = "inhibit-lexical-cookie-warning-67916.patch";
+          path = ./inhibit-lexical-cookie-warning-67916-30.patch;
+        })
+        (fetchpatch {
+          # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/970856
+          url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/01_all_treesit-0.26.patch?id=d0f47979806d9be5a190fdb4ffa1bde439b2d616";
+          hash = "sha256-3pWeRxjAhr3ntBR3xDhoDUZDjU6xICU23NUpb/Vl6R4=";
+        })
+        (fetchpatch {
+          # tree-sitter 0.26 compatibility fix, see https://bugs.gentoo.org/971731
+          url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/02_all_ts-query-pred.patch?id=86190bf195b3e17108372d8ad89eb57037180dd2";
+          hash = "sha256-0GPyfKLSaB09a8hamrSf6lx4Qk8Big4AKMOivkN1wEM=";
+        })
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        (fetchpatch {
+          # backport fix of bug#79879 to build Emacs 30 withNS on darwin
+          url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=85f2bf2bc7ba0a6557e992601658530f562e00d2";
+          hash = "sha256-Iu/9BOLe6nb9DhlsyjWeCx/qfHM9N3hOq+6g0PnZ1NY=";
+        })
+      ];
   });
 
   emacs30-macport = import ./make-emacs.nix (mkArgs {
