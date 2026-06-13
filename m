From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] gcc: always apply Darwin patches for Darwin targets
Date: Sat, 13 Jun 2026 11:50:19 +0000
Message-ID: <531338.patch.a61ec3a1137a@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338/commits/a61ec3a1137ad29a5302366f792a0f4f275152a8
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream issue was fixed, the branch has changes relevant to
`x86_64-darwin` too, and you don’t really want to target Darwin
without these patches.

We reorder the deployment target patch after the patches, as they touch
the same file, and apply it on AArch64 for all versions (but for Darwin
targets rather than hosts, which should be the relevant case anyway).

Co-Authored-By: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 .../13/gnat13-aarch64-darwin-trampoline.patch | 202 ------------------
 .../gnat-darwin-dylib-install-name-14.patch   |  21 --
 .../patches/14/libgcc-darwin-detection.patch  |  10 +-
 .../patches/15/libgcc-darwin-detection.patch  |  12 --
 .../compilers/gcc/patches/default.nix         |  46 +---
 5 files changed, 13 insertions(+), 278 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/13/gnat13-aarch64-darwin-trampoline.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch

diff --git a/pkgs/development/compilers/gcc/patches/13/gnat13-aarch64-darwin-trampoline.patch b/pkgs/development/compilers/gcc/patches/13/gnat13-aarch64-darwin-trampoline.patch
deleted file mode 100644
index 2065a90d136a..000000000000
--- a/pkgs/development/compilers/gcc/patches/13/gnat13-aarch64-darwin-trampoline.patch
+++ /dev/null
@@ -1,202 +0,0 @@
-From a41f0707bdcc9fb6dab39eb8ce7e392138d16dc0 Mon Sep 17 00:00:00 2001
-From: zinzilulo <214774502+zinzilulo@users.noreply.github.com>
-Date: Wed, 27 May 2026 18:25:14 +0100
-Subject: [PATCH] Allow GNAT 13 bootstrap on aarch64-darwin with nested
- trampoline symbol mismatch
-
-This patch renames nested function trampoline helper symbols from the
-__gcc_* namespace to __builtin_* across GCC and libgcc in order to allow
-GNAT 13 to build on aarch64-darwin under bootstrap constraints where the
-prebuilt stage1 compiler does not provide the newer symbol set.
-
-The change updates builtin definitions, Darwin export lists,
-documentation,
-and libgcc implementations of the heap trampoline hooks used by
--ftrampoline-impl=heap.
-
-This is a bootstrap compatibility workaround to bridge the ABI mismatch
-between the Alire/GNAT-FSF-build GNAT 13.2.0-2 compiler and the
-IainS/gcc-13-branch 13.4-darwin-r0 source tree.
----
- gcc/builtins.def                        | 4 ++--
- gcc/config/darwin.h                     | 8 ++++----
- gcc/doc/invoke.texi                     | 4 ++--
- gcc/tree.cc                             | 8 ++++----
- libgcc/config/aarch64/heap-trampoline.c | 8 ++++----
- libgcc/config/i386/heap-trampoline.c    | 8 ++++----
- libgcc/libgcc-std.ver.in                | 4 ++--
- libgcc/libgcc2.h                        | 4 ++--
- 8 files changed, 24 insertions(+), 24 deletions(-)
-
-diff --git a/gcc/builtins.def b/gcc/builtins.def
-index 448cf837ec8..5bf4769ae47 100644
---- a/gcc/builtins.def
-+++ b/gcc/builtins.def
-@@ -1067,8 +1067,8 @@ DEF_BUILTIN_STUB (BUILT_IN_ADJUST_TRAMPOLINE, "__builtin_adjust_trampoline")
- DEF_BUILTIN_STUB (BUILT_IN_INIT_DESCRIPTOR, "__builtin_init_descriptor")
- DEF_BUILTIN_STUB (BUILT_IN_ADJUST_DESCRIPTOR, "__builtin_adjust_descriptor")
- DEF_BUILTIN_STUB (BUILT_IN_NONLOCAL_GOTO, "__builtin_nonlocal_goto")
--DEF_EXT_LIB_BUILTIN (BUILT_IN_GCC_NESTED_PTR_CREATED, "__gcc_nested_func_ptr_created", BT_FN_VOID_PTR_PTR_PTR, ATTR_NOTHROW_LIST)
--DEF_EXT_LIB_BUILTIN (BUILT_IN_GCC_NESTED_PTR_DELETED, "__gcc_nested_func_ptr_deleted", BT_FN_VOID, ATTR_NOTHROW_LIST)
-+DEF_EXT_LIB_BUILTIN (BUILT_IN_GCC_NESTED_PTR_CREATED, "__builtin_nested_func_ptr_created", BT_FN_VOID_PTR_PTR_PTR, ATTR_NOTHROW_LIST)
-+DEF_EXT_LIB_BUILTIN (BUILT_IN_GCC_NESTED_PTR_DELETED, "__builtin_nested_func_ptr_deleted", BT_FN_VOID, ATTR_NOTHROW_LIST)
- 
- /* Implementing __builtin_setjmp.  */
- DEF_BUILTIN_STUB (BUILT_IN_SETJMP_SETUP, "__builtin_setjmp_setup")
-diff --git a/gcc/config/darwin.h b/gcc/config/darwin.h
-index 0cc6f021365..47bca6f1db1 100644
---- a/gcc/config/darwin.h
-+++ b/gcc/config/darwin.h
-@@ -433,10 +433,10 @@ extern GTY(()) int darwin_ms_struct;
- 	   ___emutls_get_address -exported_symbol ___emutls_get_address \
- 	  -U ___emutls_register_common \
- 	  -exported_symbol ___emutls_register_common \
--	  -U ___gcc_nested_func_ptr_created \
--	  -exported_symbol ___gcc_nested_func_ptr_created \
--	  -U ___gcc_nested_func_ptr_deleted \
--	  -exported_symbol ___gcc_nested_func_ptr_deleted \
-+	  -U ___builtin_nested_func_ptr_created \
-+	  -exported_symbol ___builtin_nested_func_ptr_created \
-+	  -U ___builtin_nested_func_ptr_deleted \
-+	  -exported_symbol ___builtin_nested_func_ptr_deleted \
-       }} \
-     }}}\
-     %{!r:%{!nostdlib:%{!nostartfiles:%E}}} %{T*} %{F*} "\
-diff --git a/gcc/doc/invoke.texi b/gcc/doc/invoke.texi
-index 8f82ba0ecfa..4d5bba42fcd 100644
---- a/gcc/doc/invoke.texi
-+++ b/gcc/doc/invoke.texi
-@@ -18718,8 +18718,8 @@ for nested functions.
- By default, trampolines are generated on stack.  However, certain platforms
- (such as the Apple M1) do not permit an executable stack.  Compiling with
- @option{-ftrampoline-impl=heap} generate calls to
--@code{__gcc_nested_func_ptr_created} and
--@code{__gcc_nested_func_ptr_deleted} in order to allocate and
-+@code{__builtin_nested_func_ptr_created} and
-+@code{__builtin_nested_func_ptr_deleted} in order to allocate and
- deallocate trampoline space on the executable heap.  These functions are
- implemented in libgcc, and will only be provided on specific targets:
- x86_64 Darwin, x86_64 and aarch64 Linux.  @emph{PLEASE NOTE}: Heap
-diff --git a/gcc/tree.cc b/gcc/tree.cc
-index 032b87ee1c8..54abc791c88 100644
---- a/gcc/tree.cc
-+++ b/gcc/tree.cc
-@@ -9874,17 +9874,17 @@ build_common_builtin_nodes (void)
- 					ptr_type_node, // void *func
- 					ptr_ptr_type_node, // void **dst
- 					NULL_TREE);
--      local_define_builtin ("__builtin___gcc_nested_func_ptr_created", ftype,
-+      local_define_builtin ("__builtin___builtin_nested_func_ptr_created", ftype,
- 			    BUILT_IN_GCC_NESTED_PTR_CREATED,
--			    "__gcc_nested_func_ptr_created", ECF_NOTHROW);
-+			    "__builtin_nested_func_ptr_created", ECF_NOTHROW);
-     }
- 
-   if (!builtin_decl_explicit_p (BUILT_IN_GCC_NESTED_PTR_DELETED))
-     {
-       ftype = build_function_type_list (void_type_node, NULL_TREE);
--      local_define_builtin ("__builtin___gcc_nested_func_ptr_deleted", ftype,
-+      local_define_builtin ("__builtin___builtin_nested_func_ptr_deleted", ftype,
- 			    BUILT_IN_GCC_NESTED_PTR_DELETED,
--			    "__gcc_nested_func_ptr_deleted", ECF_NOTHROW);
-+			    "__builtin_nested_func_ptr_deleted", ECF_NOTHROW);
-     }
- 
-   ftype = build_function_type_list (void_type_node,
-diff --git a/libgcc/config/aarch64/heap-trampoline.c b/libgcc/config/aarch64/heap-trampoline.c
-index b2c69aa5892..2e47cf56dc6 100644
---- a/libgcc/config/aarch64/heap-trampoline.c
-+++ b/libgcc/config/aarch64/heap-trampoline.c
-@@ -26,8 +26,8 @@ int get_trampolines_per_page (void);
- struct tramp_ctrl_data *allocate_tramp_ctrl (struct tramp_ctrl_data *parent);
- void *allocate_trampoline_page (void);
- 
--void __gcc_nested_func_ptr_created (void *chain, void *func, void **dst);
--void __gcc_nested_func_ptr_deleted (void);
-+void __builtin_nested_func_ptr_created (void *chain, void *func, void **dst);
-+void __builtin_nested_func_ptr_deleted (void);
- 
- #if defined(__linux__)
- static const unsigned char aarch64_trampoline_insns[6][4] = {
-@@ -115,7 +115,7 @@ allocate_tramp_ctrl (struct tramp_ctrl_data *parent)
- 
- HEAP_T_ATTR
- void
--__gcc_nested_func_ptr_created (void *chain, void *func, void **dst)
-+__builtin_nested_func_ptr_created (void *chain, void *func, void **dst)
- {
-   if (tramp_ctrl_curr == NULL)
-     {
-@@ -163,7 +163,7 @@ __gcc_nested_func_ptr_created (void *chain, void *func, void **dst)
- 
- HEAP_T_ATTR
- void
--__gcc_nested_func_ptr_deleted (void)
-+__builtin_nested_func_ptr_deleted (void)
- {
-   if (tramp_ctrl_curr == NULL)
-     abort ();
-diff --git a/libgcc/config/i386/heap-trampoline.c b/libgcc/config/i386/heap-trampoline.c
-index 2e8df1cfbd2..34aace2b5a6 100644
---- a/libgcc/config/i386/heap-trampoline.c
-+++ b/libgcc/config/i386/heap-trampoline.c
-@@ -26,8 +26,8 @@ int get_trampolines_per_page (void);
- struct tramp_ctrl_data *allocate_tramp_ctrl (struct tramp_ctrl_data *parent);
- void *allocate_trampoline_page (void);
- 
--void __gcc_nested_func_ptr_created (void *chain, void *func, void **dst);
--void __gcc_nested_func_ptr_deleted (void);
-+void __builtin_nested_func_ptr_created (void *chain, void *func, void **dst);
-+void __builtin_nested_func_ptr_deleted (void);
- 
- #if __x86_64__
- 
-@@ -179,7 +179,7 @@ allocate_tramp_ctrl (struct tramp_ctrl_data *parent)
- 
- HEAP_T_ATTR
- void
--__gcc_nested_func_ptr_created (void *chain, void *func, void **dst)
-+__builtin_nested_func_ptr_created (void *chain, void *func, void **dst)
- {
-   if (tramp_ctrl_curr == NULL)
-     {
-@@ -233,7 +233,7 @@ __gcc_nested_func_ptr_created (void *chain, void *func, void **dst)
- 
- HEAP_T_ATTR
- void
--__gcc_nested_func_ptr_deleted (void)
-+__builtin_nested_func_ptr_deleted (void)
- {
-   if (tramp_ctrl_curr == NULL)
-     abort ();
-diff --git a/libgcc/libgcc-std.ver.in b/libgcc/libgcc-std.ver.in
-index ad854bf0ded..acc4e6cfab8 100644
---- a/libgcc/libgcc-std.ver.in
-+++ b/libgcc/libgcc-std.ver.in
-@@ -1947,6 +1947,6 @@ GCC_7.0.0 {
- 
- %inherit GCC_14.0.0 GCC_7.0.0
- GCC_14.0.0 {
--  __gcc_nested_func_ptr_created
--  __gcc_nested_func_ptr_deleted
-+  __builtin_nested_func_ptr_created
-+  __builtin_nested_func_ptr_deleted
- }
-diff --git a/libgcc/libgcc2.h b/libgcc/libgcc2.h
-index a7a5dff0184..ac7eaab4f01 100644
---- a/libgcc/libgcc2.h
-+++ b/libgcc/libgcc2.h
-@@ -29,8 +29,8 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
- #pragma GCC visibility push(default)
- #endif
- 
--extern void __gcc_nested_func_ptr_created (void *, void *, void **);
--extern void __gcc_nested_func_ptr_deleted (void);
-+extern void __builtin_nested_func_ptr_created (void *, void *, void **);
-+extern void __builtin_nested_func_ptr_deleted (void);
- 
- extern int __gcc_bcmp (const unsigned char *, const unsigned char *, size_t);
- extern void __clear_cache (void *, void *);
--- 
-2.50.1 (Apple Git-155)
-
diff --git a/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch b/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch
deleted file mode 100644
index 195f7b10c348..000000000000
--- a/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/gcc/ada/gcc-interface/Makefile.in b/gcc/ada/gcc-interface/Makefile.in
-index 0666fc00b..0e2d53eb8 100644
---- a/gcc/ada/gcc-interface/Makefile.in
-+++ b/gcc/ada/gcc-interface/Makefile.in
-@@ -793,14 +793,14 @@ gnatlib-shared-darwin:
- 		-o libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		$(GNATRTL_NONTASKING_OBJS) $(LIBGNAT_OBJS) \
- 		$(SO_OPTS) \
--		-Wl,-install_name,@rpath/libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
-+		-Wl,-install_name,$(ADA_RTL_DSO_DIR)/libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		-nodefaultrpaths -Wl,-rpath,@loader_path/,-rpath,@loader_path/.. \
- 		-Wl,-rpath,@loader_path/../../../../ $(MISCLIB)
- 	cd $(RTSDIR); $(GCC_FOR_ADA_RTS) -dynamiclib $(PICFLAG_FOR_TARGET) \
- 		-o libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		$(GNATRTL_TASKING_OBJS) \
- 		$(SO_OPTS) \
--		-Wl,-install_name,@rpath/libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
-+		-Wl,-install_name,$(ADA_RTL_DSO_DIR)/libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		-nodefaultrpaths -Wl,-rpath,@loader_path/,-rpath,@loader_path/.. \
- 		-Wl,-rpath,@loader_path/../../../../ \
- 		$(THREADSLIB) -Wl,libgnat$(hyphen)$(LIBRARY_VERSION)$(soext)
diff --git a/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch b/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
index c08706e8097f..810d8e6f69a1 100644
--- a/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
+++ b/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
@@ -1,11 +1,9 @@
-diff --git a/libgcc/config.host b/libgcc/config.host
-index 7332903704..27a8b5bedb 100644
 --- a/libgcc/config.host
 +++ b/libgcc/config.host
-@@ -236,7 +236,7 @@
-   esac
-   tmake_file="$tmake_file t-slibgcc-darwin"
-   case ${host} in
+@@ -239,7 +239,7 @@ case ${host} in
+     x86_64-*-darwin2[0-2]*)
+       tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
 -    *-*-darwin2*)
 +    *-*-darwin2* | *-*-darwin)
        tmake_file="t-darwin-min-11 $tmake_file"
diff --git a/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch b/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
deleted file mode 100644
index 41e1c4c89869..000000000000
--- a/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/libgcc/config.host
-+++ b/libgcc/config.host
-@@ -239,8 +239,8 @@ case ${host} in
-     x86_64-*-darwin2[0-2]*)
-       tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
-       ;;
--    *-*-darwin2*)
--      tmake_file="t-darwin-min-11 $tmake_file"
-+    *-*-darwin2* | *-*-darwin)
-+      tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
-       ;;
-     *-*-darwin1[89]*)
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 5594299e447c..2b79e84a545a 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -35,12 +35,6 @@ let
   is14 = majorVersion == "14";
   is13 = majorVersion == "13";
 
-  # We only apply these patches when building a native toolchain for
-  # aarch64-darwin, as it breaks building a foreign one:
-  # https://github.com/iains/gcc-12-branch/issues/18
-  canApplyIainsDarwinPatches =
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && buildIsHost && hostIsTarget;
-
   inherit (lib) optionals optional;
 in
 
@@ -108,7 +102,7 @@ optionals noSysDirs (
 # Needed to build llvm-18 and later
 # See https://github.com/NixOS/nixpkgs/pull/354107/commits/2de1b4b14e17f42ba8b4bf43a29347c91511e008
 ++ optional (!atLeast14) ./cfi_startproc-reorder-label-09-1.diff
-++ optional (atLeast14 && !canApplyIainsDarwinPatches) ./cfi_startproc-reorder-label-14-1.diff
+++ optional (atLeast14 && !targetPlatform.isDarwin) ./cfi_startproc-reorder-label-14-1.diff
 # c++tools: Don't check --enable-default-pie.
 # --enable-default-pie breaks bootstrap gcc otherwise, because libiberty.a is not found
 ++ optional (is14 || is15) ./c++tools-dont-check-enable-default-pie.patch
@@ -120,30 +114,22 @@ optionals noSysDirs (
 
 ## Darwin
 
-# Fixes detection of Darwin on x86_64-darwin and aarch64-darwin. Otherwise, GCC uses a deployment target of 10.5, which crashes ld64.
-++ optional (
-  # this one would conflict with gcc-14-darwin-aarch64-support.patch
-  is14 && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-) ../patches/14/libgcc-darwin-detection.patch
-++ optional (atLeast15 && stdenv.hostPlatform.isDarwin) ../patches/15/libgcc-darwin-detection.patch
-
-# Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
-++ optional (
-  atLeast15 && stdenv.hostPlatform.isDarwin
-) ../patches/15/libgcc-darwin-fix-reexport.patch
-
 # Here we apply patches by Iains (https://github.com/iains)
 # GitHub's "compare" API produces unstable diffs, so we resort to reusing
 # diffs from the Homebrew repo.
-++ optionals canApplyIainsDarwinPatches (
+++ optionals targetPlatform.isDarwin (
   {
     "15" = [
+      # Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
+      ./15/libgcc-darwin-fix-reexport.patch
       # Patches from https://github.com/iains/gcc-15-branch/compare/releases/gcc-15..gcc-15.1-darwin-rc1
       (fetchpatch {
         name = "gcc-15-darwin-aarch64-support.patch";
         url = "https://raw.githubusercontent.com/Homebrew/formula-patches/a25079204c1cb3d78ba9dd7dd22b8aecce7ce264/gcc/gcc-15.1.0.diff";
         sha256 = "sha256-MJxSGv6LEP1sIM8cDqbmfUV7byV0bYgADeIBY/Teyu8=";
       })
+      # Fixes detection of Darwin deployment target.
+      ./14/libgcc-darwin-detection.patch
     ];
     "14" = [
       # Patches from https://github.com/iains/gcc-14-branch/compare/04696df09633baf97cdbbdd6e9929b9d472161d3..gcc-14.2-darwin-r2
@@ -155,12 +141,13 @@ optionals noSysDirs (
         url = "https://github.com/iains/gcc-14-branch/compare/aa4cd614456de65ee3417acb83c6cff0640144e9..3e1d48d240f4aa5223c701b5c231c66f66ab1126.diff";
         hash = "sha256-BSTSYnkBJBEm++mGerVVyaCUC4dUyXq0N1tqbk25bO4=";
       })
+      ./14/libgcc-darwin-detection.patch
     ];
-    # Patches from https://github.com/iains/gcc-13-branch/compare/b71f1de6e9cf7181a288c0f39f9b1ef6580cf5c8..gcc-13-3-darwin
     "13" = [
+      # Patches from https://github.com/iains/gcc-13-branch
       (fetchpatch {
         name = "gcc-13-darwin-aarch64-support.patch";
-        url = "https://raw.githubusercontent.com/Homebrew/formula-patches/698885df7f624d0ce15bceb79a4d9760a473b502/gcc/gcc-13.4.0.diff";
+        url = "https://raw.githubusercontent.com/Homebrew/homebrew-core/d23df58f83aeb2c3f43bdcc277a9fac0bbe3e896/Patches/gcc/gcc-13.4.0.diff";
         hash = "sha256-xqkBDFYZ6fdowtqR3kV7bR8a4Cu11RDokSzGn1k3a1w=";
       })
     ];
@@ -168,21 +155,6 @@ optionals noSysDirs (
   .${majorVersion} or [ ]
 )
 
-# Use absolute path in GNAT dylib install names on Darwin
-++ optionals (stdenv.hostPlatform.isDarwin && langAda) (
-  {
-    "15" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-    "14" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-    # After the Iains patch, GCC 13 and 14 share the same patch.
-    "13" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-  }
-  .${majorVersion} or [ ]
-)
-
-++ optional (
-  langAda && is13 && canApplyIainsDarwinPatches
-) ./13/gnat13-aarch64-darwin-trampoline.patch
-
 ++ optional (targetPlatform.isWindows || targetPlatform.isCygwin) (fetchpatch {
   name = "libstdc-fix-compilation-in-freestanding-win32.patch";
   url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-2-corngood@gmail.com/raw";
