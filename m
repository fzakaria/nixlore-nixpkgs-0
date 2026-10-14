From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.11.1 -> 26.12.0
Date: Wed, 14 Oct 2026 21:55:30 +0000
Message-ID: <574166.patch.f7b5082edb4f@nixpkgs.nixlore.dev>
In-Reply-To: <574166@nixpkgs.nixlore.dev>
References: <574166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574166/commits/f7b5082edb4f86c534c9377bbcb10009d71d1928
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d43114f5b2f89716be3b7f99923745224cd26c44)
---
 .../web/nodejs/gtest-integration-fix.patch    | 24 +++++++++++++++++++
 pkgs/development/web/nodejs/v26.nix           |  7 ++++--
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/gtest-integration-fix.patch

diff --git a/pkgs/development/web/nodejs/gtest-integration-fix.patch b/pkgs/development/web/nodejs/gtest-integration-fix.patch
new file mode 100644
index 000000000000..7d62c96309de
--- /dev/null
+++ b/pkgs/development/web/nodejs/gtest-integration-fix.patch
@@ -0,0 +1,24 @@
+From https://github.com/nodejs/node/pull/66735
+
+diff --git a/configure.py b/configure.py
+index a3769ff2d87..fb742692f53 100755
+--- a/configure.py
++++ b/configure.py
+@@ -2198,7 +2198,7 @@ def configure_napi(output):
+ def configure_library(lib, output, pkgname=None, libraries_key='libraries'):
+   shared_lib = 'shared_' + lib
+   output['variables']['node_' + shared_lib] = b(getattr(options, shared_lib))
+-  libraries = output[libraries_key]
++  libraries = output[libraries_key] if libraries_key in output else output['variables'][libraries_key]
+ 
+   if getattr(options, shared_lib):
+     (pkg_libs, pkg_cflags, pkg_libpath, _) = pkg_config(pkgname or lib)
+@@ -2968,7 +2968,7 @@ def make_bin_override():
+ configure_library('cares', output, pkgname='libcares')
+ # Only cctest uses gtest; keep it out of the node binary's link line.
+ output['variables']['node_shared_gtest_libraries'] = []
+-configure_library('gtest', output, 'node_shared_gtest_libraries')
++configure_library('gtest', output, libraries_key='node_shared_gtest_libraries')
+ configure_library('hdr_histogram', output)
+ configure_library('highway', output, pkgname='libhwy')
+ configure_library('merve', output)
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 56457dc0c56e..d230cf47fb28 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.11.1";
-  sha256 = "2c79a3c1095c7da4c549c84e90b2d28df5479315ab6d0aff9bc71dcf4c9df1e0";
+  version = "26.12.0";
+  sha256 = "ce59f9038dda0e637656fb1c36cf52c07c637922fd81d419dbba2ec129afbd35";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -65,6 +65,9 @@ buildNodejs {
         ];
         revert = true;
       })
+
+      # TODO: remove once https://github.com/nodejs/node/pull/66735 in included in a release
+      ./gtest-integration-fix.patch
     ]
     ++ gypPatches;
 }
