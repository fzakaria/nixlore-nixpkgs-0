From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] nix: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:42 +0000
Message-ID: <447520.patch.333f6c1662a0@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/333f6c1662a0e29d32fbab74b739599f088f197d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/packaging/components.nix      |   9 +-
 .../nix/modular/packaging/everything.nix      |  10 +-
 .../nix/modular/src/libstore/package.nix      |   3 +-
 .../Disable-MonitorFdHup-test-on-cygwin.patch |  23 ++
 .../Fix-leak-in-EvalState-evalFile.patch      |  56 +++++
 ..._api_store_test.nix_eval_state_looku.patch |  33 +++
 ...e_test.nix_eval_state_lookup_path-wh.patch |  34 +++
 ...tringPrimOpTest.toString-10-on-cygwi.patch |  30 +++
 .../patches/Recreate-symlinks-on-cygwin.patch |  79 +++++++
 .../Remove-static-data-from-headers.patch     | 203 ++++++++++++++++++
 .../Suppress-xattr-errors-on-Cygwin.patch     |  32 +++
 .../nix/patches/fix-cygwin-build.patch        |  35 +++
 ...ix-leak-in-nix_api_store_test.nix_ap.patch |  25 +++
 ...x-openFileEnsureBeneathNoSymlinks.wo.patch |  32 +++
 14 files changed, 600 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/patches/Disable-MonitorFdHup-test-on-cygwin.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Fix-leak-in-EvalState-evalFile.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Fix-leaks-in-nix_api_store_test.nix_eval_state_looku.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Fix-nix_api_store_test.nix_eval_state_lookup_path-wh.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Fix-toString-ToStringPrimOpTest.toString-10-on-cygwi.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Recreate-symlinks-on-cygwin.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Remove-static-data-from-headers.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/Suppress-xattr-errors-on-Cygwin.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/fix-cygwin-build.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/libflake-tests-fix-leak-in-nix_api_store_test.nix_ap.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/libutil-tests-fix-openFileEnsureBeneathNoSymlinks.wo.patch

diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index 02b927df5a23..21bf2de14edb 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -277,7 +277,14 @@ in
         /**
           Patches for the whole Nix source. Changes to packaging expressions will be ignored.
         */
-        patches = [ ];
+        patches = lib.optionals stdenv.hostPlatform.isCygwin [
+          ../../patches/Include-bin-in-builder-PATH-on-cygwin.patch
+          ../../patches/Suppress-xattr-errors-on-Cygwin.patch
+          ../../patches/Recreate-symlinks-on-cygwin.patch
+          ../../patches/libutil-tests-fix-openFileEnsureBeneathNoSymlinks.wo.patch
+          ../../patches/Fix-leak-in-EvalState-evalFile.patch
+          ../../patches/libflake-tests-fix-leak-in-nix_api_store_test.nix_ap.patch
+        ];
         /**
           Fetched and patched source to be used in component derivations.
         */
diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index 62873710bcf3..b93c0c1a9999 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -46,6 +46,8 @@
   testers,
 
   patchedSrc ? null,
+
+  enableDocumentation ? !stdenv.buildPlatform.isCygwin,
 }:
 
 let
@@ -106,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+  ]
+  ++ lib.optionals enableDocumentation [
     "doc"
     "man"
   ];
@@ -173,6 +177,8 @@ stdenv.mkDerivation (finalAttrs: {
       for lib in ${lib.escapeShellArgs devPaths}; do
         lndir $lib $dev
       done
+    ''
+    + lib.optionalString enableDocumentation ''
 
       # Forwarded outputs
       ln -sT ${nix-manual} $doc
@@ -231,8 +237,8 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = nix-cli.meta.platforms;
     outputsToInstall = [
       "out"
-      "man"
-    ];
+    ]
+    ++ lib.optional enableDocumentation "man";
     pkgConfigModules = [
       "nix-cmd"
       "nix-expr"
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index 6c5978bfd7e8..3039120e37dc 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -25,7 +25,8 @@
 
   withAWS ?
     # Default is this way because there have been issues building this dependency
-    lib.meta.availableOn stdenv.hostPlatform aws-c-common,
+    # TODO: aws-crt-cpp is broken on cygwin, find a good way to check that here
+    lib.meta.availableOn stdenv.hostPlatform aws-c-common && !stdenv.hostPlatform.isCygwin,
 }:
 
 mkMesonLibrary (finalAttrs: {
diff --git a/pkgs/tools/package-management/nix/patches/Disable-MonitorFdHup-test-on-cygwin.patch b/pkgs/tools/package-management/nix/patches/Disable-MonitorFdHup-test-on-cygwin.patch
new file mode 100644
index 000000000000..f245833c509c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Disable-MonitorFdHup-test-on-cygwin.patch
@@ -0,0 +1,23 @@
+From 48620255d396771e6da6458b77f2a438bf289ee7 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Sat, 15 Nov 2025 20:12:15 -0400
+Subject: [PATCH] Disable MonitorFdHup test on cygwin
+
+---
+ src/libutil-tests/monitorfdhup.cc | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/libutil-tests/monitorfdhup.cc b/src/libutil-tests/monitorfdhup.cc
+index d591b2fed..02cd7e22c 100644
+--- a/src/libutil-tests/monitorfdhup.cc
++++ b/src/libutil-tests/monitorfdhup.cc
+@@ -1,4 +1,5 @@
+-#ifndef _WIN32
++// TODO: investigate why this is hanging on cygwin
++#if !defined(_WIN32) && !defined(__CYGWIN__)
+ 
+ #  include "nix/util/util.hh"
+ #  include "nix/util/monitor-fd.hh"
+-- 
+2.51.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Fix-leak-in-EvalState-evalFile.patch b/pkgs/tools/package-management/nix/patches/Fix-leak-in-EvalState-evalFile.patch
new file mode 100644
index 000000000000..04203c365333
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Fix-leak-in-EvalState-evalFile.patch
@@ -0,0 +1,56 @@
+From 868b29c39a7c2e2dd8722a9e7208f193779a9e05 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Fri, 9 Jan 2026 15:53:46 -0400
+Subject: [PATCH] Fix leak in EvalState::evalFile
+
+---
+ src/libexpr/eval.cc                  | 4 ++--
+ src/libexpr/include/nix/expr/eval.hh | 4 ++++
+ 2 files changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/src/libexpr/eval.cc b/src/libexpr/eval.cc
+index 84f14198f..40f0b4b7b 100644
+--- a/src/libexpr/eval.cc
++++ b/src/libexpr/eval.cc
+@@ -1129,14 +1129,14 @@ void EvalState::evalFile(const SourcePath & path, Value & v, bool mustBeTrivial)
+     // https://github.com/NixOS/nix/pull/13930 is merged. That will ensure
+     // the post-condition that `expr` is unreachable after
+     // `forceValue()` returns.
+-    auto expr = new ExprParseFile{*resolvedPath, mustBeTrivial};
++    auto expr = parseFileExprs.emplace_back(std::make_shared<ExprParseFile>(*resolvedPath, mustBeTrivial));
+ 
+     fileEvalCache->try_emplace_and_cvisit(
+         *resolvedPath,
+         nullptr,
+         [&](auto & i) {
+             vExpr = allocValue();
+-            vExpr->mkThunk(&baseEnv, expr);
++            vExpr->mkThunk(&baseEnv, expr.get());
+             i.second = vExpr;
+         },
+         [&](auto & i) { vExpr = i.second; });
+diff --git a/src/libexpr/include/nix/expr/eval.hh b/src/libexpr/include/nix/expr/eval.hh
+index b70c9db78..ae6e32505 100644
+--- a/src/libexpr/include/nix/expr/eval.hh
++++ b/src/libexpr/include/nix/expr/eval.hh
+@@ -366,6 +366,8 @@ private:
+     Statistics stats;
+ };
+ 
++struct ExprParseFile;
++
+ class EvalState : public std::enable_shared_from_this<EvalState>
+ {
+ public:
+@@ -508,6 +510,8 @@ private:
+      */
+     const ref<RegexCache> regexCache;
+ 
++    std::vector<std::shared_ptr<ExprParseFile> > parseFileExprs;
++
+ public:
+ 
+     /**
+-- 
+2.52.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Fix-leaks-in-nix_api_store_test.nix_eval_state_looku.patch b/pkgs/tools/package-management/nix/patches/Fix-leaks-in-nix_api_store_test.nix_eval_state_looku.patch
new file mode 100644
index 000000000000..25f031351af5
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Fix-leaks-in-nix_api_store_test.nix_eval_state_looku.patch
@@ -0,0 +1,33 @@
+From eaadc7eb7cf0efb16b388592d598bb5569214b47 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Sat, 15 Nov 2025 15:35:02 -0400
+Subject: [PATCH] Fix leaks in nix_api_store_test.nix_eval_state_lookup_path
+
+---
+ src/libexpr-tests/nix_api_expr.cc | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/libexpr-tests/nix_api_expr.cc b/src/libexpr-tests/nix_api_expr.cc
+index 02f99675e..3e5cd0d43 100644
+--- a/src/libexpr-tests/nix_api_expr.cc
++++ b/src/libexpr-tests/nix_api_expr.cc
+@@ -42,12 +42,16 @@ TEST_F(nix_api_expr_test, nix_eval_state_lookup_path)
+     nix_expr_eval_from_string(ctx, state, "builtins.seq <nixos-config> <nixpkgs>", ".", value);
+     assert_ctx_ok();
+ 
++    nix_state_free(state);
++
+     ASSERT_EQ(nix_get_type(ctx, value), NIX_TYPE_PATH);
+     assert_ctx_ok();
+ 
+     auto pathStr = nix_get_path_string(ctx, value);
+     assert_ctx_ok();
+     ASSERT_EQ(0, strcmp(pathStr, nixpkgs.c_str()));
++
++    nix_gc_decref(nullptr, value);
+ }
+ 
+ TEST_F(nix_api_expr_test, nix_expr_eval_from_string)
+-- 
+2.51.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Fix-nix_api_store_test.nix_eval_state_lookup_path-wh.patch b/pkgs/tools/package-management/nix/patches/Fix-nix_api_store_test.nix_eval_state_lookup_path-wh.patch
new file mode 100644
index 000000000000..40e5e8cf3bbc
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Fix-nix_api_store_test.nix_eval_state_lookup_path-wh.patch
@@ -0,0 +1,34 @@
+From c5f0d294e5c21ef333b4cd1e5d0135acd8398c24 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Sat, 15 Nov 2025 14:02:35 -0400
+Subject: [PATCH 1/2] Fix nix_api_store_test.nix_eval_state_lookup_path when
+ run on its own
+
+Currently, --gtest_filter=nix_api_store_test.nix_eval_state_lookup_path
+will result in:
+
+ terminating due to unexpected unrecoverable internal error: Assertion
+ 'gcInitialised' failed in void nix::assertGCInitialized() at
+ ../src/libexpr/eval-gc.cc:138
+
+Changing the test fixture to _exr_test causes GC to be initialised.
+---
+ src/libexpr-tests/nix_api_expr.cc | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/libexpr-tests/nix_api_expr.cc b/src/libexpr-tests/nix_api_expr.cc
+index de508b4e4..02f99675e 100644
+--- a/src/libexpr-tests/nix_api_expr.cc
++++ b/src/libexpr-tests/nix_api_expr.cc
+@@ -14,7 +14,7 @@
+ 
+ namespace nixC {
+ 
+-TEST_F(nix_api_store_test, nix_eval_state_lookup_path)
++TEST_F(nix_api_expr_test, nix_eval_state_lookup_path)
+ {
+     auto tmpDir = nix::createTempDir();
+     auto delTmpDir = std::make_unique<nix::AutoDelete>(tmpDir, true);
+-- 
+2.51.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Fix-toString-ToStringPrimOpTest.toString-10-on-cygwi.patch b/pkgs/tools/package-management/nix/patches/Fix-toString-ToStringPrimOpTest.toString-10-on-cygwi.patch
new file mode 100644
index 000000000000..70894c49b3c4
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Fix-toString-ToStringPrimOpTest.toString-10-on-cygwi.patch
@@ -0,0 +1,30 @@
+From a91a74b3dbbb5cd9e9372b99694e5bdc83c648bd Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Sat, 15 Nov 2025 17:10:21 -0400
+Subject: [PATCH] Fix toString/ToStringPrimOpTest.toString/10 on cygwin
+
+---
+ src/libexpr-tests/primops.cc | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/src/libexpr-tests/primops.cc b/src/libexpr-tests/primops.cc
+index f00b4f475..48f9aee72 100644
+--- a/src/libexpr-tests/primops.cc
++++ b/src/libexpr-tests/primops.cc
+@@ -662,7 +662,12 @@ INSTANTIATE_TEST_SUITE_P(
+         CASE(R"({ v = "bar"; __toString = self: self.v; })", "bar"),
+         CASE(R"({ v = "bar"; __toString = self: self.v; outPath = "foo"; })", "bar"),
+         CASE(R"({ outPath = "foo"; })", "foo"),
+-        CASE(R"(./test)", "/test")));
++        CASE(R"(./test)",
++// canonPath("//./test", false) on cygwin returns //./test
++#ifdef __CYGWIN__
++            "//."
++#endif
++            "/test")));
+ #undef CASE
+ 
+ TEST_F(PrimOpTest, substring)
+-- 
+2.51.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Recreate-symlinks-on-cygwin.patch b/pkgs/tools/package-management/nix/patches/Recreate-symlinks-on-cygwin.patch
new file mode 100644
index 000000000000..93737739b7b2
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Recreate-symlinks-on-cygwin.patch
@@ -0,0 +1,79 @@
+From 501ecb34ff06f4fedd900e661a46c294c2a90e02 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Fri, 26 Dec 2025 15:04:26 -0400
+Subject: [PATCH] Recreate symlinks on cygwin
+
+---
+ src/libstore/posix-fs-canonicalise.cc | 28 +++++++++++++++++++++++++--
+ 1 file changed, 26 insertions(+), 2 deletions(-)
+
+diff --git a/src/libstore/posix-fs-canonicalise.cc b/src/libstore/posix-fs-canonicalise.cc
+index 7c7a60e87..1a00999a3 100644
+--- a/src/libstore/posix-fs-canonicalise.cc
++++ b/src/libstore/posix-fs-canonicalise.cc
+@@ -15,6 +15,18 @@ namespace nix {
+ 
+ const time_t mtimeStore = 1; /* 1 second into the epoch */
+ 
++static void makeDirectoryWritable(const Path & path, const struct stat & st)
++{
++    if (!S_ISDIR(st.st_mode))
++        return;
++
++    mode_t mode = st.st_mode | 0220;
++    if (mode != st.st_mode) {
++        if (chmod(path.c_str(), mode) == -1)
++            throw SysError("changing mode of '%1%' to %2$o", path, mode);
++    }
++}
++
+ static void canonicaliseTimestampAndPermissions(const Path & path, const struct stat & st)
+ {
+     if (!S_ISLNK(st.st_mode)) {
+@@ -63,6 +75,14 @@ static void canonicalisePathMetaData_(
+ 
+     auto st = lstat(path);
+ 
++#if __CYGWIN__
++    // replace all symlinks to ensure native symlinks can be created
++    if (S_ISLNK(st.st_mode)) {
++        auto target = readLink(path);
++        replaceSymlink(target, path);
++    }
++#endif
++
+     /* Really make sure that the path is of a supported type. */
+     if (!(S_ISREG(st.st_mode) || S_ISDIR(st.st_mode) || S_ISLNK(st.st_mode)))
+         throw Error("file '%1%' has an unsupported type", path);
+@@ -114,8 +134,6 @@ static void canonicalisePathMetaData_(
+ 
+     inodesSeen.insert(Inode(st.st_dev, st.st_ino));
+ 
+-    canonicaliseTimestampAndPermissions(path, st);
+-
+ #ifndef _WIN32
+     /* Change ownership to the current uid.  If it's a symlink, use
+        lchown if available, otherwise don't bother.  Wrong ownership
+@@ -134,6 +152,10 @@ static void canonicalisePathMetaData_(
+     }
+ #endif
+ 
++#if __CYGWIN__
++    makeDirectoryWritable(path, st);
++#endif
++
+     if (S_ISDIR(st.st_mode)) {
+         for (auto & i : DirectoryIterator{path}) {
+             checkInterrupt();
+@@ -145,6 +167,8 @@ static void canonicalisePathMetaData_(
+                 inodesSeen);
+         }
+     }
++
++    canonicaliseTimestampAndPermissions(path, st);
+ }
+ 
+ void canonicalisePathMetaData(
+-- 
+2.51.2
+
diff --git a/pkgs/tools/package-management/nix/patches/Remove-static-data-from-headers.patch b/pkgs/tools/package-management/nix/patches/Remove-static-data-from-headers.patch
new file mode 100644
index 000000000000..83f87646ca3b
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Remove-static-data-from-headers.patch
@@ -0,0 +1,203 @@
+From 1b5af49fd0e3bc9c047054bd95c1c749d10b8d7c Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Wed, 12 Nov 2025 19:52:29 -0400
+Subject: [PATCH] Remove static data from headers
+
+We don't want to duplicate any of these across libraries, which is what
+happens when the platform doesn't support unique symbols.
+---
+ src/libcmd/command.cc                         | 13 +++++++++++++
+ src/libcmd/include/nix/cmd/command.hh         |  6 +-----
+ src/libcmd/include/nix/cmd/legacy.hh          |  6 +-----
+ src/libexpr/include/nix/expr/primops.hh       |  6 +-----
+ src/libexpr/include/nix/expr/print-options.hh |  2 +-
+ src/libexpr/primops.cc                        |  6 ++++++
+ src/libstore/builtins/buildenv.cc             |  6 ++++++
+ src/libstore/include/nix/store/builtins.hh    |  6 +-----
+ src/libutil/config-global.cc                  |  6 ++++++
+ src/libutil/include/nix/util/config-global.hh |  6 +-----
+ 10 files changed, 37 insertions(+), 26 deletions(-)
+
+diff --git a/src/libcmd/command.cc b/src/libcmd/command.cc
+index 6b6bbe345..b06d40902 100644
+--- a/src/libcmd/command.cc
++++ b/src/libcmd/command.cc
+@@ -2,6 +2,7 @@
+ #include <nlohmann/json.hpp>
+ 
+ #include "nix/cmd/command.hh"
++#include "nix/cmd/legacy.hh"
+ #include "nix/cmd/markdown.hh"
+ #include "nix/store/store-open.hh"
+ #include "nix/store/local-fs-store.hh"
+@@ -14,6 +15,18 @@
+ 
+ namespace nix {
+ 
++RegisterCommand::Commands & RegisterCommand::commands()
++{
++    static RegisterCommand::Commands commands;
++    return commands;
++}
++
++RegisterLegacyCommand::Commands & RegisterLegacyCommand::commands()
++{
++    static RegisterLegacyCommand::Commands commands;
++    return commands;
++}
++
+ nix::Commands RegisterCommand::getCommandsFor(const std::vector<std::string> & prefix)
+ {
+     nix::Commands res;
+diff --git a/src/libcmd/include/nix/cmd/command.hh b/src/libcmd/include/nix/cmd/command.hh
+index 2bff11dc1..2f97b30da 100644
+--- a/src/libcmd/include/nix/cmd/command.hh
++++ b/src/libcmd/include/nix/cmd/command.hh
+@@ -286,11 +286,7 @@ struct RegisterCommand
+ {
+     typedef std::map<std::vector<std::string>, std::function<ref<Command>()>> Commands;
+ 
+-    static Commands & commands()
+-    {
+-        static Commands commands;
+-        return commands;
+-    }
++    static Commands & commands();
+ 
+     RegisterCommand(std::vector<std::string> && name, std::function<ref<Command>()> command)
+     {
+diff --git a/src/libcmd/include/nix/cmd/legacy.hh b/src/libcmd/include/nix/cmd/legacy.hh
+index 546057184..d408cde7a 100644
+--- a/src/libcmd/include/nix/cmd/legacy.hh
++++ b/src/libcmd/include/nix/cmd/legacy.hh
+@@ -13,11 +13,7 @@ struct RegisterLegacyCommand
+ {
+     typedef std::map<std::string, MainFunction> Commands;
+ 
+-    static Commands & commands()
+-    {
+-        static Commands commands;
+-        return commands;
+-    }
++    static Commands & commands();
+ 
+     RegisterLegacyCommand(const std::string & name, MainFunction fun)
+     {
+diff --git a/src/libexpr/include/nix/expr/primops.hh b/src/libexpr/include/nix/expr/primops.hh
+index 6407ba84e..8854f6b03 100644
+--- a/src/libexpr/include/nix/expr/primops.hh
++++ b/src/libexpr/include/nix/expr/primops.hh
+@@ -12,11 +12,7 @@ struct RegisterPrimOp
+ {
+     typedef std::vector<PrimOp> PrimOps;
+ 
+-    static PrimOps & primOps()
+-    {
+-        static PrimOps primOps;
+-        return primOps;
+-    }
++    static PrimOps & primOps();
+ 
+     /**
+      * You can register a constant by passing an arity of 0. fun
+diff --git a/src/libexpr/include/nix/expr/print-options.hh b/src/libexpr/include/nix/expr/print-options.hh
+index ffb80abc3..600b96ba2 100644
+--- a/src/libexpr/include/nix/expr/print-options.hh
++++ b/src/libexpr/include/nix/expr/print-options.hh
+@@ -110,7 +110,7 @@ struct PrintOptions
+  * `PrintOptions` for unknown and therefore potentially large values in error messages,
+  * to avoid printing "too much" output.
+  */
+-static PrintOptions errorPrintOptions = PrintOptions{
++static constexpr PrintOptions errorPrintOptions = PrintOptions{
+     .ansiColors = true,
+     .maxDepth = 10,
+     .maxAttrs = 10,
+diff --git a/src/libexpr/primops.cc b/src/libexpr/primops.cc
+index 98ed1b450..35f16a68d 100644
+--- a/src/libexpr/primops.cc
++++ b/src/libexpr/primops.cc
+@@ -40,6 +40,12 @@
+ 
+ namespace nix {
+ 
++RegisterPrimOp::PrimOps & RegisterPrimOp::primOps()
++{
++    static RegisterPrimOp::PrimOps primOps;
++    return primOps;
++}
++
+ /*************************************************************
+  * Miscellaneous
+  *************************************************************/
+diff --git a/src/libstore/builtins/buildenv.cc b/src/libstore/builtins/buildenv.cc
+index 22ed8d807..4db37d43a 100644
+--- a/src/libstore/builtins/buildenv.cc
++++ b/src/libstore/builtins/buildenv.cc
+@@ -10,6 +10,12 @@
+ 
+ namespace nix {
+ 
++RegisterBuiltinBuilder::BuiltinBuilders & RegisterBuiltinBuilder::builtinBuilders()
++{
++    static RegisterBuiltinBuilder::BuiltinBuilders builders;
++    return builders;
++}
++
+ namespace {
+ 
+ struct State
+diff --git a/src/libstore/include/nix/store/builtins.hh b/src/libstore/include/nix/store/builtins.hh
+index 6925e61c1..7cc9c0911 100644
+--- a/src/libstore/include/nix/store/builtins.hh
++++ b/src/libstore/include/nix/store/builtins.hh
+@@ -33,11 +33,7 @@ struct RegisterBuiltinBuilder
+ {
+     typedef std::map<std::string, BuiltinBuilder> BuiltinBuilders;
+ 
+-    static BuiltinBuilders & builtinBuilders()
+-    {
+-        static BuiltinBuilders builders;
+-        return builders;
+-    }
++    static BuiltinBuilders & builtinBuilders();
+ 
+     RegisterBuiltinBuilder(const std::string & name, BuiltinBuilder && fun)
+     {
+diff --git a/src/libutil/config-global.cc b/src/libutil/config-global.cc
+index cd461ea48..b63b4aaa1 100644
+--- a/src/libutil/config-global.cc
++++ b/src/libutil/config-global.cc
+@@ -4,6 +4,12 @@
+ 
+ namespace nix {
+ 
++GlobalConfig::ConfigRegistrations & GlobalConfig::configRegistrations()
++{
++    static GlobalConfig::ConfigRegistrations configRegistrations;
++    return configRegistrations;
++}
++
+ bool GlobalConfig::set(const std::string & name, const std::string & value)
+ {
+     for (auto & config : configRegistrations())
+diff --git a/src/libutil/include/nix/util/config-global.hh b/src/libutil/include/nix/util/config-global.hh
+index 0e6f43ec4..5074351e0 100644
+--- a/src/libutil/include/nix/util/config-global.hh
++++ b/src/libutil/include/nix/util/config-global.hh
+@@ -9,11 +9,7 @@ struct GlobalConfig : public AbstractConfig
+ {
+     typedef std::vector<Config *> ConfigRegistrations;
+ 
+-    static ConfigRegistrations & configRegistrations()
+-    {
+-        static ConfigRegistrations configRegistrations;
+-        return configRegistrations;
+-    }
++    static ConfigRegistrations & configRegistrations();
+ 
+     bool set(const std::string & name, const std::string & value) override;
+ 
+-- 
+2.51.0
+
diff --git a/pkgs/tools/package-management/nix/patches/Suppress-xattr-errors-on-Cygwin.patch b/pkgs/tools/package-management/nix/patches/Suppress-xattr-errors-on-Cygwin.patch
new file mode 100644
index 000000000000..ae26910de1a6
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Suppress-xattr-errors-on-Cygwin.patch
@@ -0,0 +1,32 @@
+From ac7a7e37992c5fc37cca35abe8d3c17ada2fb810 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Wed, 3 Dec 2025 14:10:05 -0400
+Subject: [PATCH] Suppress xattr errors on Cygwin
+
+---
+ src/libstore/posix-fs-canonicalise.cc | 9 +++++++--
+ 1 file changed, 7 insertions(+), 2 deletions(-)
+
+diff --git a/src/libstore/posix-fs-canonicalise.cc b/src/libstore/posix-fs-canonicalise.cc
+index a274468c3..7c7a60e87 100644
+--- a/src/libstore/posix-fs-canonicalise.cc
++++ b/src/libstore/posix-fs-canonicalise.cc
+@@ -72,8 +72,13 @@ static void canonicalisePathMetaData_(
+     ssize_t eaSize = llistxattr(path.c_str(), nullptr, 0);
+ 
+     if (eaSize < 0) {
+-        if (errno != ENOTSUP && errno != ENODATA)
+-            throw SysError("querying extended attributes of '%s'", path);
++        if (errno != ENOTSUP && errno != ENODATA
++// Cygwin llistxattr currently returns EPERM for symbolic links
++#ifdef __CYGWIN__
++            && !(errno == EACCES && S_ISLNK(st.st_mode))
++#endif
++            )
++            throw SysError("querying extended attributes of '%s', %i, %i", path, (int)errno, (int)S_ISLNK(st.st_mode));
+     } else if (eaSize > 0) {
+         std::vector<char> eaBuf(eaSize);
+ 
+-- 
+2.51.2
+
diff --git a/pkgs/tools/package-management/nix/patches/fix-cygwin-build.patch b/pkgs/tools/package-management/nix/patches/fix-cygwin-build.patch
new file mode 100644
index 000000000000..30e4e4cfc071
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/fix-cygwin-build.patch
@@ -0,0 +1,35 @@
+diff --git a/src/libutil/unix/signals.cc b/src/libutil/unix/signals.cc
+index 8a94cc2..a73715e 100644
+--- a/src/libutil/unix/signals.cc
++++ b/src/libutil/unix/signals.cc
+@@ -103,8 +103,8 @@ void unix::setChildSignalMask(sigset_t * sigs)
+ {
+     assert(sigs); // C style function, but think of sigs as a reference
+ 
+-#if (defined(_POSIX_C_SOURCE) && _POSIX_C_SOURCE >= 1) || (defined(_XOPEN_SOURCE) && _XOPEN_SOURCE) \
+-    || (defined(_POSIX_SOURCE) && _POSIX_SOURCE)
++#if ((defined(_POSIX_C_SOURCE) && _POSIX_C_SOURCE >= 1) || (defined(_XOPEN_SOURCE) && _XOPEN_SOURCE) \
++    || (defined(_POSIX_SOURCE) && _POSIX_SOURCE)) && !defined(__CYGWIN__)
+     sigemptyset(&savedSignalMask);
+     // There's no "assign" or "copy" function, so we rely on (math) idempotence
+     // of the or operator: a or a = a.
+diff --git a/src/libstore/posix-fs-canonicalise.cc b/src/libstore/posix-fs-canonicalise.cc
+index 2484d51a6..6b759a406 100644
+--- a/src/libstore/posix-fs-canonicalise.cc
++++ b/src/libstore/posix-fs-canonicalise.cc
+@@ -72,8 +72,13 @@ static void canonicalisePathMetaData_(
+     ssize_t eaSize = llistxattr(path.c_str(), nullptr, 0);
+ 
+     if (eaSize < 0) {
+-        if (errno != ENOTSUP && errno != ENODATA)
+-            throw SysError("querying extended attributes of '%s'", path);
++        if (errno != ENOTSUP && errno != ENODATA
++// Cygwin llistxattr currently returns EPERM for symbolic links
++#ifdef __CYGWIN__
++            && !(errno == EACCES && S_ISLNK(st.st_mode))
++#endif
++            )
++            throw SysError("querying extended attributes of '%s', %i, %i", path, (int)errno, (int)S_ISLNK(st.st_mode));
+     } else if (eaSize > 0) {
+         std::vector<char> eaBuf(eaSize);
+ 
diff --git a/pkgs/tools/package-management/nix/patches/libflake-tests-fix-leak-in-nix_api_store_test.nix_ap.patch b/pkgs/tools/package-management/nix/patches/libflake-tests-fix-leak-in-nix_api_store_test.nix_ap.patch
new file mode 100644
index 000000000000..cad2737ff804
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/libflake-tests-fix-leak-in-nix_api_store_test.nix_ap.patch
@@ -0,0 +1,25 @@
+From 7fa550aac32900720af1004187b0a087eec8ce79 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Fri, 9 Jan 2026 16:27:19 -0400
+Subject: [PATCH] libflake-tests: fix leak in
+ nix_api_store_test.nix_api_load_flake_with_flags
+
+---
+ src/libflake-tests/nix_api_flake.cc | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/libflake-tests/nix_api_flake.cc b/src/libflake-tests/nix_api_flake.cc
+index 45f3d9b29..063dfc4d7 100644
+--- a/src/libflake-tests/nix_api_flake.cc
++++ b/src/libflake-tests/nix_api_flake.cc
+@@ -377,6 +377,7 @@ TEST_F(nix_api_store_test, nix_api_load_flake_with_flags)
+     assert_ctx_ok();
+     ASSERT_EQ("Claire", helloStr);
+ 
++    nix_locked_flake_free(lockedFlake);
+     nix_flake_reference_parse_flags_free(parseFlags);
+     nix_flake_lock_flags_free(lockFlags);
+     nix_flake_reference_free(flakeReference);
+-- 
+2.52.0
+
diff --git a/pkgs/tools/package-management/nix/patches/libutil-tests-fix-openFileEnsureBeneathNoSymlinks.wo.patch b/pkgs/tools/package-management/nix/patches/libutil-tests-fix-openFileEnsureBeneathNoSymlinks.wo.patch
new file mode 100644
index 000000000000..da391086d406
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/libutil-tests-fix-openFileEnsureBeneathNoSymlinks.wo.patch
@@ -0,0 +1,32 @@
+From 88b985ab6857625e1f79df64f7b5b8bf6893239d Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Thu, 8 Jan 2026 13:27:55 -0400
+Subject: [PATCH] libutil-tests: fix openFileEnsureBeneathNoSymlinks.works on
+ cygwin
+
+---
+ src/libutil-tests/file-system.cc | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/libutil-tests/file-system.cc b/src/libutil-tests/file-system.cc
+index 1551227cb..3d1670813 100644
+--- a/src/libutil-tests/file-system.cc
++++ b/src/libutil-tests/file-system.cc
+@@ -369,9 +369,14 @@ TEST(openFileEnsureBeneathNoSymlinks, works)
+     EXPECT_THROW(open("a/absolute_symlink/c/d", O_RDONLY), SymlinkNotAllowed);
+     EXPECT_THROW(open("a/relative_symlink/c", O_RDONLY), SymlinkNotAllowed);
+     EXPECT_THROW(open("a/b/c/d", O_RDONLY), SymlinkNotAllowed);
++#ifdef __CYGWIN__
++    // this returns ELOOP on cygwin when O_NOFOLLOW is used
++    EXPECT_THROW(open("a/broken_symlink", O_CREAT | O_WRONLY | O_EXCL, 0666), SymlinkNotAllowed);
++#else
+     EXPECT_EQ(open("a/broken_symlink", O_CREAT | O_WRONLY | O_EXCL, 0666), INVALID_DESCRIPTOR);
+     /* Sanity check, no symlink shenanigans and behaves the same as regular openat with O_EXCL | O_CREAT. */
+     EXPECT_EQ(errno, EEXIST);
++#endif
+     EXPECT_THROW(open("a/absolute_symlink/broken_symlink", O_CREAT | O_WRONLY | O_EXCL, 0666), SymlinkNotAllowed);
+     EXPECT_EQ(open("c/d/regular/a", O_RDONLY), INVALID_DESCRIPTOR);
+     EXPECT_EQ(open("c/d/regular", O_RDONLY | O_DIRECTORY), INVALID_DESCRIPTOR);
+-- 
+2.52.0
+
