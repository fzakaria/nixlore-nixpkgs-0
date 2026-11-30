From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.13.1 -> 26.14.0
Date: Mon, 30 Nov 2026 23:55:58 +0000
Message-ID: <595862.patch.7422e4f17d6a@nixpkgs.nixlore.dev>
In-Reply-To: <595862@nixpkgs.nixlore.dev>
References: <595862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595862/commits/7422e4f17d6aa155038b5c93ce2840a008740083
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d7a7bffffe7f5d463c94cecfdf3924d71ab3172)
---
 .../web/nodejs/gtest-integration-fix.patch    | 24 -------------------
 pkgs/development/web/nodejs/v26.nix           |  7 ++----
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/gtest-integration-fix.patch

diff --git a/pkgs/development/web/nodejs/gtest-integration-fix.patch b/pkgs/development/web/nodejs/gtest-integration-fix.patch
deleted file mode 100644
index 7d62c96309de..000000000000
--- a/pkgs/development/web/nodejs/gtest-integration-fix.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From https://github.com/nodejs/node/pull/66735
-
-diff --git a/configure.py b/configure.py
-index a3769ff2d87..fb742692f53 100755
---- a/configure.py
-+++ b/configure.py
-@@ -2198,7 +2198,7 @@ def configure_napi(output):
- def configure_library(lib, output, pkgname=None, libraries_key='libraries'):
-   shared_lib = 'shared_' + lib
-   output['variables']['node_' + shared_lib] = b(getattr(options, shared_lib))
--  libraries = output[libraries_key]
-+  libraries = output[libraries_key] if libraries_key in output else output['variables'][libraries_key]
- 
-   if getattr(options, shared_lib):
-     (pkg_libs, pkg_cflags, pkg_libpath, _) = pkg_config(pkgname or lib)
-@@ -2968,7 +2968,7 @@ def make_bin_override():
- configure_library('cares', output, pkgname='libcares')
- # Only cctest uses gtest; keep it out of the node binary's link line.
- output['variables']['node_shared_gtest_libraries'] = []
--configure_library('gtest', output, 'node_shared_gtest_libraries')
-+configure_library('gtest', output, libraries_key='node_shared_gtest_libraries')
- configure_library('hdr_histogram', output)
- configure_library('highway', output, pkgname='libhwy')
- configure_library('merve', output)
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index f156039675f7..d9ef167e055b 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.13.1";
-  sha256 = "a7f6204ff63b6a2cd274d48903285abb86ed53a99070e532d4c2fd787457d9e6";
+  version = "26.14.0";
+  sha256 = "41986f2c0cca26730f1861865b4f2ef51b15abc16865f564ca20f87010aad622";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -65,9 +65,6 @@ buildNodejs {
         ];
         revert = true;
       })
-
-      # TODO: remove once https://github.com/nodejs/node/pull/66735 in included in a release
-      ./gtest-integration-fix.patch
     ]
     ++ gypPatches;
 }
