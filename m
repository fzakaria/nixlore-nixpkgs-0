From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: 3.53.3 -> 3.54.0
Date: Sat, 10 Oct 2026 13:48:28 +0000
Message-ID: <572495.patch.7955589cfccc@nixpkgs.nixlore.dev>
In-Reply-To: <572495@nixpkgs.nixlore.dev>
References: <572495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572495/commits/7955589cfcccfd4c941090aec6a04441910c0246
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.sqlite.org/releaselog/3_54_0.html
---
 pkgs/development/libraries/sqlite/default.nix | 60 +++----------------
 pkgs/development/libraries/sqlite/tools.nix   |  4 +-
 2 files changed, 9 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index bf8ac6194a0e..c325d1db4249 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   unzip,
   tcl,
   zlib,
@@ -29,17 +28,17 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite${lib.optionalString interactive "-interactive"}";
-  version = "3.53.3";
+  version = "3.54.0";
 
   # nixpkgs-update: no auto update
   # NB! Make sure to update ./tools.nix src (in the same directory).
   src = fetchurl {
     url = "https://sqlite.org/2026/sqlite-src-${archiveVersion finalAttrs.version}.zip";
-    hash = "sha256-u4C/ijv/wZJBzoq6WkvHTpw5gAE8sLXw8JdqmVFpQq8=";
+    hash = "sha256-iEdlmCHgxRFr0UqUZEyCupMrLZoFrIGvLjSvgUqtfFg=";
   };
   docsrc = fetchurl {
     url = "https://sqlite.org/2026/sqlite-doc-${archiveVersion finalAttrs.version}.zip";
-    hash = "sha256-Fo+Zhph2vPTbjZPvoqSDqcgVNlN9AZAMWM110KZ8yic=";
+    hash = "sha256-dnQsv6quvqU1XGtHShjKhQq1EGJfwz+kLQJQ/8rCepU=";
   };
 
   outputs = [
@@ -61,16 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Make test failures actually fail the build
-    (fetchpatch {
-      name = "0001-sqlite-testrunner-communicate-test-failure-to-make.patch";
-      url = "https://github.com/sqlite/sqlite/commit/4e4962f6b303688412746b54200ff5402c047aee.patch";
-      includes = [
-        "test/testrunner.tcl"
-      ];
-      hash = "sha256-DLV2ML2zzjd1nEVScDF1sFDdZm1CrOWt5M10rRwXYCY=";
-    })
-
     # Fix fts3corrupt4.test failure on big-endian
     # https://sqlite.org/forum/forumpost/40492f69f7
     # Doesn't seem to have been submitted yet :(
@@ -78,36 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://src.fedoraproject.org/rpms/sqlite/raw/faea37529752d0134154f3678443e2822a105834/f/sqlite-3.53.3-fix-fts3corrupt4-test.patch";
       hash = "sha256-cfwBOomIjm8szInOqKZfg2lmRM9K663ujKR3wVmAtrE=";
     })
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    # Add a missing `-DBUILD_sqlite` to one place in the makefile
-    #
-    # TODO(@Ericson2314): drop once a release contains it, and (before that)
-    # make unconditional (it is not cross-specific) next mass rebuild.
-    (fetchpatch {
-      url = "https://github.com/sqlite/sqlite/commit/67c202ab67398f6a27eaa6316e31254c065928cd.patch";
-      includes = [ "main.mk" ];
-      hash = "sha256-JJnIF/2SmGgPzQe7E4DmC61komZpbmjnIemggpBPLdM=";
-    })
-
-    # --with-tcl and --with-tclsh were tangled together in bad ways. These
-    # two commits untangle them, which unbreaks our cross builds. They were
-    # merged to trunk in 8364e34cbd9e.
-    #
-    # https://sqlite.org/forum/forumpost/fe9e99eb27c8c2ba
-    #
-    # TODO make it unconditional next mass rebuild, and drop it entirely
-    # once a release contains it.
-    (fetchpatch {
-      url = "https://github.com/sqlite/sqlite/commit/d501b949a39d276494c8e36cdc2b94bfe28e671c.patch";
-      includes = [ "autosetup/sqlite-config.tcl" ];
-      hash = "sha256-eTeb1o1aCjXG5jv3jK6KtSA7Lcr7lrUY+sI0iq/U8zU=";
-    })
-    (fetchpatch {
-      url = "https://github.com/sqlite/sqlite/commit/e4e1b4a464e632fb06870114081d06ce7c53a1de.patch";
-      includes = [ "autosetup/sqlite-config.tcl" ];
-      hash = "sha256-uMhQDSP1jTj/Mz/24oOi84tE4bAINmplDoKJGxUGD1A=";
-    })
   ];
 
   # capi3c.test is a copy of capi3.test, but upstream only disabled the
@@ -149,16 +108,11 @@ stdenv.mkDerivation (finalAttrs: {
     (if stdenv.hostPlatform.isStatic then "--disable-tcl" else "--with-tcl=${lib.getLib tcl}/lib")
     # Enabling limit-on-update/delete by adding -DSQLITE_ENABLE_UPDATE_DELETE_LIMIT to NIX_CFLAGS_COMPILE does not work: the lemon parser generator (built early in buildPhase) doesn't receive the flag when it's invoked, as it's not been wrapped with Nix magic.
     "--enable-update-limit"
+    # This names only what runs the code generators, not
+    # the library, so it is the build platform's and is orthogonal to both
+    # `--with-tcl` and `--disable-tcl`.
+    "--with-tclsh=${lib.getExe' buildPackages.tcl "tclsh"}"
   ]
-  # With the patch above this names only what runs the code generators, not
-  # the library, so it is the build platform's and is orthogonal to both
-  # `--with-tcl` and `--disable-tcl`.
-  #
-  # TODO pass this unconditionally next mass rebuild: which interpreter runs
-  # the generators is not something to leave to a search of `PATH`.
-  ++ lib.optional (
-    stdenv.buildPlatform != stdenv.hostPlatform
-  ) "--with-tclsh=${lib.getExe' buildPackages.tcl "tclsh"}"
   ++ lib.optional (!interactive) "--disable-readline"
   # autosetup only looks up readline.h in predefined set of directories.
   ++ lib.optional interactive "--with-readline-header=${lib.getDev readline}/include/readline/readline.h"
diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
index 8ff4f5555116..d955de214459 100644
--- a/pkgs/development/libraries/sqlite/tools.nix
+++ b/pkgs/development/libraries/sqlite/tools.nix
@@ -19,14 +19,14 @@ let
     }:
     stdenv.mkDerivation rec {
       inherit pname;
-      version = "3.53.3";
+      version = "3.54.0";
 
       # nixpkgs-update: no auto update
       src =
         assert version == sqlite.version;
         fetchurl {
           url = "https://sqlite.org/2026/sqlite-src-${archiveVersion version}.zip";
-          hash = "sha256-u4C/ijv/wZJBzoq6WkvHTpw5gAE8sLXw8JdqmVFpQq8=";
+          hash = "sha256-iEdlmCHgxRFr0UqUZEyCupMrLZoFrIGvLjSvgUqtfFg=";
         };
 
       nativeBuildInputs = [ unzip ];
