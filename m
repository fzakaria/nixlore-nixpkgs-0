From: "Chase Dillard" <c.dillard@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ceph: change patch to substituteInPlace
Date: Fri, 27 Feb 2026 17:56:02 +0000
Message-ID: <494887.patch.f09f6d0abc77@nixpkgs.nixlore.dev>
In-Reply-To: <494887@nixpkgs.nixlore.dev>
References: <494887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494887/commits/f09f6d0abc778898037a738d742dde4fd4607fba
X-GitHub-Login: Risa-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/ndctl.patch | 52 --------------------------------
 pkgs/by-name/ce/ceph/package.nix | 27 +++--------------
 2 files changed, 4 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/ndctl.patch

diff --git a/pkgs/by-name/ce/ceph/ndctl.patch b/pkgs/by-name/ce/ceph/ndctl.patch
deleted file mode 100644
index 9c0835db9c17..000000000000
--- a/pkgs/by-name/ce/ceph/ndctl.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/src/pmdk/src/libpmem2/badblocks_ndctl.c b/src/pmdk/src/libpmem2/badblocks_ndctl.c
-index 76f724c12..b4da3b8ba 100644
---- a/src/pmdk/src/libpmem2/badblocks_ndctl.c
-+++ b/src/pmdk/src/libpmem2/badblocks_ndctl.c
-@@ -16,7 +16,7 @@
- #include <sys/sysmacros.h>
- #include <fcntl.h>
- #include <ndctl/libndctl.h>
--#include <ndctl/libdaxctl.h>
-+#include <daxctl/libdaxctl.h>
- 
- #include "libpmem2.h"
- #include "pmem2_utils.h"
-diff --git a/src/pmdk/src/libpmem2/region_namespace_ndctl.c b/src/pmdk/src/libpmem2/region_namespace_ndctl.c
-index 1383796a9..e31185984 100644
---- a/src/pmdk/src/libpmem2/region_namespace_ndctl.c
-+++ b/src/pmdk/src/libpmem2/region_namespace_ndctl.c
-@@ -6,7 +6,7 @@
-  */
- 
- #include <ndctl/libndctl.h>
--#include <ndctl/libdaxctl.h>
-+#include <daxctl/libdaxctl.h>
- #include <sys/sysmacros.h>
- #include <fcntl.h>
- 
-diff --git a/src/pmdk/src/libpmem2/usc_ndctl.c b/src/pmdk/src/libpmem2/usc_ndctl.c
-index be63e879b..c58032a83 100644
---- a/src/pmdk/src/libpmem2/usc_ndctl.c
-+++ b/src/pmdk/src/libpmem2/usc_ndctl.c
-@@ -5,7 +5,7 @@
-  * usc_ndctl.c -- pmem2 usc function for platforms using ndctl
-  */
- #include <ndctl/libndctl.h>
--#include <ndctl/libdaxctl.h>
-+#include <daxctl/libdaxctl.h>
- #include <sys/types.h>
- #include <sys/sysmacros.h>
- #include <fcntl.h>
-diff --git a/src/pmdk/src/tools/daxio/daxio.c b/src/pmdk/src/tools/daxio/daxio.c
-index 66cd0b7ae..7f2c89d48 100644
---- a/src/pmdk/src/tools/daxio/daxio.c
-+++ b/src/pmdk/src/tools/daxio/daxio.c
-@@ -21,7 +21,7 @@
- #include <string.h>
- 
- #include <ndctl/libndctl.h>
--#include <ndctl/libdaxctl.h>
-+#include <daxctl/libdaxctl.h>
- #include <libpmem.h>
- 
- #include "util.h"
diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index a5e10e3a349b..713c821844a7 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -249,25 +249,6 @@ let
       meta = getMeta "Ceph common module for code shared by manager modules";
     };
 
-  # Watch out for python <> boost compatibility
-  # python = python313.override {
-  #   self = python;
-  #   packageOverrides =
-  #     self: super:
-  #     {
-  #       kubernetes = super.kubernetes.overridePythonAttrs (old: rec {
-  #         version = "18.20.0";
-  #         src = fetchFromGitHub {
-  #           owner = "kubernetes-client";
-  #           repo = "python";
-  #           rev = "v${version}";
-  #           sha256 = "1sawp62j7h0yksmg9jlv4ik9b9i1a1w9syywc9mv8x89wibf5ql1";
-  #           fetchSubmodules = true;
-  #         };
-  #       });
-  #     };
-  # };
-
   boost' = boost187.override {
     enablePython = true;
     inherit python;
@@ -437,10 +418,6 @@ stdenv.mkDerivation {
     "${placeholder "out"}/${ceph-python-env.sitePackages}"
   ];
 
-  patches = [
-    ./ndctl.patch
-  ];
-
   # * `unset AS` because otherwise the Ceph CMake build errors with
   #       configure: error: No modern nasm or yasm found as required. Nasm should be v2.11.01 or later (v2.13 for AVX512) and yasm should be 1.2.0 or later.
   #   because the code at
@@ -455,6 +432,10 @@ stdenv.mkDerivation {
   preConfigure = ''
     unset AS
 
+    substituteInPlace src/pmdk/src/libpmem2/{badblocks,region_namespace,usc}_ndctl.c \
+                      src/pmdk/src/tools/daxio/daxio.c \
+      --replace-fail "<ndctl/libdaxctl.h>" "<daxctl/libdaxctl.h>"
+
     substituteInPlace src/common/module.c \
       --replace "char command[128];" "char command[256];" \
       --replace "/sbin/modinfo"  "${kmod}/bin/modinfo" \
