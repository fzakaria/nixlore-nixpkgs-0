From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{18,19,20,21}.lld: initialize `Symbol` fields in the constructor
Date: Wed, 30 Sep 2026 14:39:51 +0000
Message-ID: <568680.patch.904e03b711c3@nixpkgs.nixlore.dev>
In-Reply-To: <568680@nixpkgs.nixlore.dev>
References: <568680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568680/commits/904e03b711c35a17c428d195b93f0697285704fe
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lld relies on a memset that GCC 16 is allowed to optimize away, leaving
some symbol fields uninitialized. With lld 21, this makes `ld -r` emit
broken section symbols, which breaks LTO kernel module builds
(see ClangBuiltLinux/linux#2162). 18 through 20 should have the same
bug, but I haven't seen it break there myself.

This backports llvm/llvm-project@4d5dffb594 and
llvm/llvm-project@070e505ce2, which landed in 22.1.8.
---
 .../18/lld/initialize-symbol-fields.patch     | 102 ++++++++++++++++++
 .../19/lld/initialize-symbol-fields.patch     | 102 ++++++++++++++++++
 .../20/lld/initialize-symbol-fields.patch     | 101 +++++++++++++++++
 .../compilers/llvm/common/lld/default.nix     |   4 +
 .../compilers/llvm/common/patches.nix         |  16 +++
 5 files changed, 325 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
 create mode 100644 pkgs/development/compilers/llvm/19/lld/initialize-symbol-fields.patch
 create mode 100644 pkgs/development/compilers/llvm/20/lld/initialize-symbol-fields.patch

diff --git a/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch b/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
new file mode 100644
index 000000000000..af4593d3dfd7
--- /dev/null
+++ b/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
@@ -0,0 +1,102 @@
+From 4d5dffb59420df29cc3b419a7fc90834aed7f7a9 Mon Sep 17 00:00:00 2001
+From: Fangrui Song <i@maskray.me>
+Date: Sat, 16 May 2026 21:38:18 +0000
+Subject: [PATCH] [ELF] Initialize Symbol fields in the constructor instead of
+ via memset (#198129)
+
+`initSectionsAndLocalSyms` and `makeDefined` memset the storage to zero
+and then placement-new a Symbol-derived object into it. Placement new
+begins a new object's lifetime. The standard does not seem to guarantee
+the memset bytes carry into members the constructor leaves
+uninitialized.
+
+lld built by GCC 16 can make Valgrind report reads of Symbol::flags
+(via getSymSectionIndex during finalizeSections) as uses of
+uninitialized values (ClangBuiltLinux/linux#2162).
+
+This patch reinstates the per-field initialization that commit
+778742760534 ("[ELF] Avoid redundant assignment to Symbol fields. NFC")
+had replaced with a bulk memset.
+
+(cherry picked from commit 905a88b923433eb8cd83677ea55bee82eb9ba498)
+
+Squashed with 070e505ce21d ("[LLD][ELF] Add missing initialization of
+Symbol `used` member.") and rebased onto 18.1.8, which has a different
+set of Symbol bitfields.
+---
+--- a/ELF/InputFiles.cpp
++++ b/ELF/InputFiles.cpp
+@@ -1134,7 +1134,6 @@
+   if (!firstGlobal)
+     return;
+   SymbolUnion *locals = makeThreadLocalN<SymbolUnion>(firstGlobal);
+-  memset(locals, 0, sizeof(SymbolUnion) * firstGlobal);
+ 
+   ArrayRef<Elf_Sym> eSyms = this->getELFSyms<ELFT>();
+   for (size_t i = 0, end = firstGlobal; i != end; ++i) {
+@@ -1165,7 +1164,6 @@
+     else
+       new (symbols[i]) Defined(this, name, STB_LOCAL, eSym.st_other, type,
+                                eSym.st_value, eSym.st_size, sec);
+-    symbols[i]->partition = 1;
+     symbols[i]->isUsedInRegularObj = true;
+   }
+ }
+--- a/ELF/Symbols.h
++++ b/ELF/Symbols.h
+@@ -112,7 +112,7 @@
+   uint8_t symbolKind;
+ 
+   // The partition whose dynamic symbol table contains this symbol's definition.
+-  uint8_t partition;
++  uint8_t partition = 1;
+ 
+   // True if this symbol is preemptible at load time.
+   uint8_t isPreemptible : 1;
+@@ -254,8 +254,13 @@
+   Symbol(Kind k, InputFile *file, StringRef name, uint8_t binding,
+          uint8_t stOther, uint8_t type)
+       : file(file), nameData(name.data()), nameSize(name.size()), type(type),
+-        binding(binding), stOther(stOther), symbolKind(k), exportDynamic(false),
+-        archSpecificBit(false) {}
++        binding(binding), stOther(stOther), symbolKind(k), isPreemptible(false),
++        isUsedInRegularObj(false), used(false), exportDynamic(false),
++        inDynamicList(false), referenced(false), referencedAfterWrap(false),
++        traced(false), hasVersionSuffix(false), isInIplt(false),
++        gotInIgot(false), folded(false), archSpecificBit(false),
++        scriptDefined(false), dsoDefined(false), dsoProtected(false),
++        versionScriptAssigned(false), thunkAccessed(false) {}
+ 
+   void overwrite(Symbol &sym, Kind k) const {
+     if (sym.traced)
+@@ -307,18 +312,18 @@
+ 
+   // Temporary flags used to communicate which symbol entries need PLT and GOT
+   // entries during postScanRelocations();
+-  std::atomic<uint16_t> flags;
++  std::atomic<uint16_t> flags = 0;
+ 
+   // A symAux index used to access GOT/PLT entry indexes. This is allocated in
+   // postScanRelocations().
+-  uint32_t auxIdx;
+-  uint32_t dynsymIndex;
++  uint32_t auxIdx = 0;
++  uint32_t dynsymIndex = 0;
+ 
+   // If `file` is SharedFile (for SharedSymbol or copy-relocated Defined), this
+   // represents the Verdef index within the input DSO, which will be converted
+   // to a Verneed index in the output. Otherwise, this represents the Verdef
+   // index (VER_NDX_LOCAL, VER_NDX_GLOBAL, or a named version).
+-  uint16_t versionId;
++  uint16_t versionId = 0;
+   uint8_t versionScriptAssigned : 1;
+ 
+   // True if targeted by a range extension thunk.
+@@ -550,7 +555,6 @@
+ 
+ template <typename... T> Defined *makeDefined(T &&...args) {
+   auto *sym = getSpecificAllocSingleton<SymbolUnion>().Allocate();
+-  memset(sym, 0, sizeof(Symbol));
+   auto &s = *new (reinterpret_cast<Defined *>(sym)) Defined(std::forward<T>(args)...);
+   return &s;
+ }
diff --git a/pkgs/development/compilers/llvm/19/lld/initialize-symbol-fields.patch b/pkgs/development/compilers/llvm/19/lld/initialize-symbol-fields.patch
new file mode 100644
index 000000000000..a7c801d2bee6
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/lld/initialize-symbol-fields.patch
@@ -0,0 +1,102 @@
+From 4d5dffb59420df29cc3b419a7fc90834aed7f7a9 Mon Sep 17 00:00:00 2001
+From: Fangrui Song <i@maskray.me>
+Date: Sat, 16 May 2026 21:38:18 +0000
+Subject: [PATCH] [ELF] Initialize Symbol fields in the constructor instead of
+ via memset (#198129)
+
+`initSectionsAndLocalSyms` and `makeDefined` memset the storage to zero
+and then placement-new a Symbol-derived object into it. Placement new
+begins a new object's lifetime. The standard does not seem to guarantee
+the memset bytes carry into members the constructor leaves
+uninitialized.
+
+lld built by GCC 16 can make Valgrind report reads of Symbol::flags
+(via getSymSectionIndex during finalizeSections) as uses of
+uninitialized values (ClangBuiltLinux/linux#2162).
+
+This patch reinstates the per-field initialization that commit
+778742760534 ("[ELF] Avoid redundant assignment to Symbol fields. NFC")
+had replaced with a bulk memset.
+
+(cherry picked from commit 905a88b923433eb8cd83677ea55bee82eb9ba498)
+
+Squashed with 070e505ce21d ("[LLD][ELF] Add missing initialization of
+Symbol `used` member.") and rebased onto 19.1.7, which has a different
+set of Symbol bitfields.
+---
+--- a/ELF/InputFiles.cpp
++++ b/ELF/InputFiles.cpp
+@@ -1192,7 +1192,6 @@
+   if (!firstGlobal)
+     return;
+   SymbolUnion *locals = makeThreadLocalN<SymbolUnion>(firstGlobal);
+-  memset(locals, 0, sizeof(SymbolUnion) * firstGlobal);
+ 
+   ArrayRef<Elf_Sym> eSyms = this->getELFSyms<ELFT>();
+   for (size_t i = 0, end = firstGlobal; i != end; ++i) {
+@@ -1223,7 +1222,6 @@
+     else
+       new (symbols[i]) Defined(this, name, STB_LOCAL, eSym.st_other, type,
+                                eSym.st_value, eSym.st_size, sec);
+-    symbols[i]->partition = 1;
+     symbols[i]->isUsedInRegularObj = true;
+   }
+ }
+--- a/ELF/Symbols.h
++++ b/ELF/Symbols.h
+@@ -112,7 +112,7 @@
+   uint8_t symbolKind;
+ 
+   // The partition whose dynamic symbol table contains this symbol's definition.
+-  uint8_t partition;
++  uint8_t partition = 1;
+ 
+   // True if this symbol is preemptible at load time.
+   LLVM_PREFERRED_TYPE(bool)
+@@ -263,8 +263,13 @@
+   Symbol(Kind k, InputFile *file, StringRef name, uint8_t binding,
+          uint8_t stOther, uint8_t type)
+       : file(file), nameData(name.data()), nameSize(name.size()), type(type),
+-        binding(binding), stOther(stOther), symbolKind(k), exportDynamic(false),
+-        archSpecificBit(false) {}
++        binding(binding), stOther(stOther), symbolKind(k), isPreemptible(false),
++        isUsedInRegularObj(false), used(false), exportDynamic(false),
++        inDynamicList(false), referenced(false), referencedAfterWrap(false),
++        traced(false), hasVersionSuffix(false), isInIplt(false),
++        gotInIgot(false), folded(false), archSpecificBit(false),
++        scriptDefined(false), dsoDefined(false), dsoProtected(false),
++        versionScriptAssigned(false), thunkAccessed(false) {}
+ 
+   void overwrite(Symbol &sym, Kind k) const {
+     if (sym.traced)
+@@ -323,18 +328,18 @@
+ 
+   // Temporary flags used to communicate which symbol entries need PLT and GOT
+   // entries during postScanRelocations();
+-  std::atomic<uint16_t> flags;
++  std::atomic<uint16_t> flags = 0;
+ 
+   // A symAux index used to access GOT/PLT entry indexes. This is allocated in
+   // postScanRelocations().
+-  uint32_t auxIdx;
+-  uint32_t dynsymIndex;
++  uint32_t auxIdx = 0;
++  uint32_t dynsymIndex = 0;
+ 
+   // If `file` is SharedFile (for SharedSymbol or copy-relocated Defined), this
+   // represents the Verdef index within the input DSO, which will be converted
+   // to a Verneed index in the output. Otherwise, this represents the Verdef
+   // index (VER_NDX_LOCAL, VER_NDX_GLOBAL, or a named version).
+-  uint16_t versionId;
++  uint16_t versionId = 0;
+   LLVM_PREFERRED_TYPE(bool)
+   uint8_t versionScriptAssigned : 1;
+ 
+@@ -568,7 +573,6 @@
+ 
+ template <typename... T> Defined *makeDefined(T &&...args) {
+   auto *sym = getSpecificAllocSingleton<SymbolUnion>().Allocate();
+-  memset(sym, 0, sizeof(Symbol));
+   auto &s = *new (reinterpret_cast<Defined *>(sym)) Defined(std::forward<T>(args)...);
+   return &s;
+ }
diff --git a/pkgs/development/compilers/llvm/20/lld/initialize-symbol-fields.patch b/pkgs/development/compilers/llvm/20/lld/initialize-symbol-fields.patch
new file mode 100644
index 000000000000..3f34bca1a76b
--- /dev/null
+++ b/pkgs/development/compilers/llvm/20/lld/initialize-symbol-fields.patch
@@ -0,0 +1,101 @@
+From 4d5dffb59420df29cc3b419a7fc90834aed7f7a9 Mon Sep 17 00:00:00 2001
+From: Fangrui Song <i@maskray.me>
+Date: Sat, 16 May 2026 21:38:18 +0000
+Subject: [PATCH] [ELF] Initialize Symbol fields in the constructor instead of
+ via memset (#198129)
+
+`initSectionsAndLocalSyms` and `makeDefined` memset the storage to zero
+and then placement-new a Symbol-derived object into it. Placement new
+begins a new object's lifetime. The standard does not seem to guarantee
+the memset bytes carry into members the constructor leaves
+uninitialized.
+
+lld built by GCC 16 can make Valgrind report reads of Symbol::flags
+(via getSymSectionIndex during finalizeSections) as uses of
+uninitialized values (ClangBuiltLinux/linux#2162).
+
+This patch reinstates the per-field initialization that commit
+778742760534 ("[ELF] Avoid redundant assignment to Symbol fields. NFC")
+had replaced with a bulk memset.
+
+(cherry picked from commit 905a88b923433eb8cd83677ea55bee82eb9ba498)
+
+Squashed with 070e505ce21d ("[LLD][ELF] Add missing initialization of
+Symbol `used` member.") and rebased onto 20.1.8.
+---
+--- a/ELF/InputFiles.cpp
++++ b/ELF/InputFiles.cpp
+@@ -1175,7 +1175,6 @@
+   if (!firstGlobal)
+     return;
+   SymbolUnion *locals = makeThreadLocalN<SymbolUnion>(firstGlobal);
+-  memset(locals, 0, sizeof(SymbolUnion) * firstGlobal);
+ 
+   ArrayRef<Elf_Sym> eSyms = this->getELFSyms<ELFT>();
+   for (size_t i = 0, end = firstGlobal; i != end; ++i) {
+@@ -1211,7 +1210,6 @@
+     else
+       new (symbols[i]) Defined(ctx, this, name, STB_LOCAL, eSym.st_other, type,
+                                eSym.st_value, eSym.st_size, sec);
+-    symbols[i]->partition = 1;
+     symbols[i]->isUsedInRegularObj = true;
+   }
+ }
+--- a/ELF/Symbols.h
++++ b/ELF/Symbols.h
+@@ -102,7 +102,7 @@
+   uint8_t symbolKind;
+ 
+   // The partition whose dynamic symbol table contains this symbol's definition.
+-  uint8_t partition;
++  uint8_t partition = 1;
+ 
+   // True if this symbol is preemptible at load time.
+   //
+@@ -242,8 +242,13 @@
+   Symbol(Kind k, InputFile *file, StringRef name, uint8_t binding,
+          uint8_t stOther, uint8_t type)
+       : file(file), nameData(name.data()), nameSize(name.size()), type(type),
+-        binding(binding), stOther(stOther), symbolKind(k), ltoCanOmit(false),
+-        archSpecificBit(false) {}
++        binding(binding), stOther(stOther), symbolKind(k), isPreemptible(false),
++        isUsedInRegularObj(false), used(false), isExported(false),
++        ltoCanOmit(false), traced(false), hasVersionSuffix(false),
++        isInIplt(false), gotInIgot(false), folded(false),
++        archSpecificBit(false), scriptDefined(false), dsoDefined(false),
++        dsoProtected(false), versionScriptAssigned(false), thunkAccessed(false),
++        inDynamicList(false), referenced(false), referencedAfterWrap(false) {}
+ 
+   void overwrite(Symbol &sym, Kind k) const {
+     if (sym.traced)
+@@ -302,18 +307,18 @@
+ 
+   // Temporary flags used to communicate which symbol entries need PLT and GOT
+   // entries during postScanRelocations();
+-  std::atomic<uint16_t> flags;
++  std::atomic<uint16_t> flags = 0;
+ 
+   // A ctx.symAux index used to access GOT/PLT entry indexes. This is allocated
+   // in postScanRelocations().
+-  uint32_t auxIdx;
+-  uint32_t dynsymIndex;
++  uint32_t auxIdx = 0;
++  uint32_t dynsymIndex = 0;
+ 
+   // If `file` is SharedFile (for SharedSymbol or copy-relocated Defined), this
+   // represents the Verdef index within the input DSO, which will be converted
+   // to a Verneed index in the output. Otherwise, this represents the Verdef
+   // index (VER_NDX_LOCAL, VER_NDX_GLOBAL, or a named version).
+-  uint16_t versionId;
++  uint16_t versionId = 0;
+   LLVM_PREFERRED_TYPE(bool)
+   uint8_t versionScriptAssigned : 1;
+ 
+@@ -524,7 +529,6 @@
+ 
+ template <typename... T> Defined *makeDefined(T &&...args) {
+   auto *sym = getSpecificAllocSingleton<SymbolUnion>().Allocate();
+-  memset(sym, 0, sizeof(Symbol));
+   auto &s = *new (reinterpret_cast<Defined *>(sym)) Defined(std::forward<T>(args)...);
+   return &s;
+ }
diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index b4b9cbabd40e..c09c1c4e9d61 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (getVersionFile "lld/gnu-install-dirs.patch")
   ]
+  # https://github.com/llvm/llvm-project/pull/198129, which is fixed in 22.1.8
+  ++ lib.optional (lib.versionOlder release_version "22") (
+    getVersionFile "lld/initialize-symbol-fields.patch"
+  )
   ++ lib.optional (lib.versions.major release_version == "18") (
     # https://github.com/llvm/llvm-project/pull/97122
     fetchpatch {
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 6e4e8531605a..67eba4cc227e 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -20,6 +20,22 @@
       path = ../18;
     }
   ];
+  "lld/initialize-symbol-fields.patch" = [
+    {
+      before = "19";
+      path = ../18;
+    }
+    {
+      after = "19";
+      before = "20";
+      path = ../19;
+    }
+    {
+      after = "20";
+      before = "22";
+      path = ../20;
+    }
+  ];
   "lldb/backport-ParseTrieEntries-fixes.patch" = [
     {
       before = "22";
