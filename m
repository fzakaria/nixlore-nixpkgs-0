From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gfan: 0.7->0.8beta
Date: Tue, 18 Aug 2026 23:19:25 +0000
Message-ID: <554108.patch.4aa71f2adf34@nixpkgs.nixlore.dev>
In-Reply-To: <554108@nixpkgs.nixlore.dev>
References: <554108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554108/commits/4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfan/gfan-0.7-macos.patch     | 139 ------------------
 .../gfan/gfan-0.8beta-libcxx-threading.patch  | 138 +++++++++++++++++
 pkgs/by-name/gf/gfan/package.nix              |  25 ++--
 3 files changed, 149 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gfan/gfan-0.7-macos.patch
 create mode 100644 pkgs/by-name/gf/gfan/gfan-0.8beta-libcxx-threading.patch

diff --git a/pkgs/by-name/gf/gfan/gfan-0.7-macos.patch b/pkgs/by-name/gf/gfan/gfan-0.7-macos.patch
deleted file mode 100644
index 9a1bfe31e30e..000000000000
--- a/pkgs/by-name/gf/gfan/gfan-0.7-macos.patch
+++ /dev/null
@@ -1,139 +0,0 @@
-diff --git a/src/app_components.cpp b/src/app_components.cpp
-index 407c23e..8fc0d86 100644
---- a/src/app_components.cpp
-+++ b/src/app_components.cpp
-@@ -162,7 +162,6 @@ void connectedComponentsOfSlices(PostComplex<mvtyp>& pc, bool saveNoncomets, boo
-   */
-   if (potentialsOutputAndStop) {
-     std::for_each(
--		  std::execution::seq, 
- 		  potentials.begin(),
- 		  potentials.end(),
- 		  [](Rational p)
-@@ -180,7 +179,6 @@ void connectedComponentsOfSlices(PostComplex<mvtyp>& pc, bool saveNoncomets, boo
- 		  });
-   } else {
-     std::for_each(
--		  std::execution::par,//fails to trigger parallelism
- 		  potentials.begin(),
- 		  potentials.end(),
- 		  [pc,minConePotential,maxConePotential,saveNoncomets](Rational p)
-diff --git a/src/gfanlib_circuittableint.h b/src/gfanlib_circuittableint.h
-index 2b5ced4..d53fbec 100644
---- a/src/gfanlib_circuittableint.h
-+++ b/src/gfanlib_circuittableint.h
-@@ -25,6 +25,7 @@ namespace gfan{
-   template<typename> struct MyMakeUnsigned;
-   template <> struct MyMakeUnsigned<int>{typedef unsigned int type;};
-   template <> struct MyMakeUnsigned<long int>{typedef unsigned long int type;};
-+  template <> struct MyMakeUnsigned<long long int>{typedef unsigned long long int type;};
-   template <> struct MyMakeUnsigned<__int128>{typedef unsigned __int128 type;};
-
-   class MVMachineIntegerOverflow: public std::exception
-@@ -92,6 +93,15 @@ static std::string toStr(__uint32_t b)
-        return s.str();
- }
-
-+#ifndef _64BITLONGINT
-+static std::string toStr(long int b)
-+{
-+       std::stringstream s;
-+       s<<b;
-+       return s.str();
-+}
-+#endif
-+
- class my256s{
- public:
-        __int128_t lo,hi;
-@@ -213,6 +221,10 @@ static __int128_t extMul(long int a, long int b)
- {
-        return ((__int128_t)a)*((__int128_t)b);
- }
-+static __int128_t extMul(long long int a, long long int b)
-+{
-+       return ((__int128_t)a)*((__int128_t)b);
-+}
-
- static __uint128_t unsignedProd64(uint64_t x,uint64_t y)
- {
-diff --git a/src/gfanlib_memoryresource.cpp b/src/gfanlib_memoryresource.cpp
-index 238a9f8..515f116 100644
---- a/src/gfanlib_memoryresource.cpp
-+++ b/src/gfanlib_memoryresource.cpp
-@@ -10,7 +10,7 @@
- StackResource stackResource(10160000);
- StackResource stackResource2(10160000);
- 
--std::string memoryResourceToString(const std::experimental::pmr::memory_resource *mr)
-+std::string memoryResourceToString(const std::pmr::memory_resource *mr)
- {
- 	if(get_default_resource()==mr)
- 	{
-diff --git a/src/gfanlib_memoryresource.h b/src/gfanlib_memoryresource.h
-index 3eb9e2c..74a5c64 100644
---- a/src/gfanlib_memoryresource.h
-+++ b/src/gfanlib_memoryresource.h
-@@ -6,9 +6,9 @@
-  *      Author: anders
-  */
- 
--#include <experimental/memory_resource>
-+#include <memory_resource>
- #include <iostream>
--#include <experimental/vector>
-+#include <vector>
- #include <assert.h>
- 
- 
-@@ -42,9 +42,9 @@ void test() {
- 
- template<typename a>
- //using std::experimental::pmr pmr;
--using pmrvector=std::experimental::pmr::vector<a>;
--typedef std::experimental::pmr::memory_resource MR; //Maybe this should be polymorphic_allocator<byte> instead - at least for the constructors using these
--using std::experimental::pmr::get_default_resource;
-+using pmrvector=std::pmr::vector<a>;
-+typedef std::pmr::memory_resource MR; //Maybe this should be polymorphic_allocator<byte> instead - at least for the constructors using these
-+using std::pmr::get_default_resource;
- 
- //DELETE
- class ResourceWrapper: public MR{
-@@ -76,7 +76,7 @@ public:
- 	}
- };
- 
--class StackResource: public std::experimental::pmr::memory_resource{
-+class StackResource: public std::pmr::memory_resource{
-   /*
-    *
-    * Layout of memory
-@@ -98,7 +98,7 @@ class StackResource: public std::experimental::pmr::memory_resource{
- 	The header is 4 byte aligned, while the alignment of each block is specified at allocation.
-    */
- public:
--  std::experimental::pmr::vector<char> mem;
-+  std::pmr::vector<char> mem;
-   int topHeader;
-   int nbytes;
-   memory_resource* parentResource;
-@@ -124,8 +124,8 @@ public:
- 	  return (firstPossible+((align-1)|(minimumAlignment-1)))& ~((align-1)|(minimumAlignment-1));
-   }
-   StackResource(int nbytes_,
--		memory_resource* parentResource_=std::experimental::pmr::new_delete_resource(),
--		memory_resource* fallBackResource_=std::experimental::pmr::null_memory_resource()):
-+		memory_resource* parentResource_=std::pmr::new_delete_resource(),
-+		memory_resource* fallBackResource_=std::pmr::null_memory_resource()):
- 	topHeader(0),
-     nbytes(nbytes_),
-     mem(nbytes_,parentResource_),
-@@ -254,7 +254,7 @@ public:
- };
- 
- 
--std::string memoryResourceToString(const std::experimental::pmr::memory_resource *mr);
-+std::string memoryResourceToString(const std::pmr::memory_resource *mr);
- 
- // DELETE?
- class ResourceInvariant
diff --git a/pkgs/by-name/gf/gfan/gfan-0.8beta-libcxx-threading.patch b/pkgs/by-name/gf/gfan/gfan-0.8beta-libcxx-threading.patch
new file mode 100644
index 000000000000..86cd8dedb4f7
--- /dev/null
+++ b/pkgs/by-name/gf/gfan/gfan-0.8beta-libcxx-threading.patch
@@ -0,0 +1,138 @@
+diff --git a/Makefile b/Makefile
+--- a/Makefile
++++ b/Makefile
+@@ -152,7 +152,6 @@ CCLINKER    = $(CXX)
+ #CXX         = $(PREFIX)g++-8.1
+ #CCLINKER    = $(CXX)
+ 
+-# macOS: use Homebrew GCC (supports std::execution::par via TBB backend)
+ ifeq ($(UNAME_S),Darwin)
+ CC       = gcc-15
+ CXX      = g++-15
+diff --git a/src/app_components.cpp b/src/app_components.cpp
+--- a/src/app_components.cpp
++++ b/src/app_components.cpp
+@@ -6,7 +6,6 @@
+  */
+ 
+ #include <thread>
+-#include <execution>
+ #include <iostream>
+ #include <fstream>
+ #include <filesystem>
+@@ -162,7 +161,6 @@ void connectedComponentsOfSlices(PostComplex<mvtyp>& pc, bool saveNoncomets, boo
+   */
+   if (potentialsOutputAndStop) {
+     std::for_each(
+-		  std::execution::seq, 
+ 		  potentials.begin(),
+ 		  potentials.end(),
+ 		  [](Rational p)
+@@ -180,7 +178,6 @@ void connectedComponentsOfSlices(PostComplex<mvtyp>& pc, bool saveNoncomets, boo
+ 		  });
+   } else {
+     std::for_each(
+-		  std::execution::par,//fails to trigger parallelism
+ 		  potentials.begin(),
+ 		  potentials.end(),
+ 		  [pc,minConePotential,maxConePotential,saveNoncomets](Rational p)
+diff --git a/src/app_halfopenconecomponents.cpp b/src/app_halfopenconecomponents.cpp
+--- a/src/app_halfopenconecomponents.cpp
++++ b/src/app_halfopenconecomponents.cpp
+@@ -13,6 +13,7 @@
+ 
+ #include <mutex>
+ #include <thread>
++#include <tbb/parallel_for_each.h>
+ 
+ #include "gfanlib_tableau.h"
+ #include "gfanapplication.h"
+@@ -90,7 +91,7 @@ public:
+ 		  atomic_int64_t numberOfNonEmptyCones=0;
+ 		  ThreadSafeSequenceStreamIterator i(inputFileOption.getFreshStreamReference());
+ 		  vector<int> dummy(100);
+-		  std::for_each(std::execution::par, dummy.begin(),dummy.end(),[&i,&numberOfNonEmptyCones,&allowedVertices,&mtx,&connectivityThroughEdges](size_t t)
++		  tbb::parallel_for_each(dummy.begin(),dummy.end(),[&i,&numberOfNonEmptyCones,&allowedVertices,&mtx,&connectivityThroughEdges](size_t t)
+ 				  {
+ 			  std::cerr<<t<<"\n";
+ 			  while(auto s1=i.getNextString())
+@@ -136,7 +137,7 @@ public:
+ 			  ThreadSafeSequenceStreamIterator i(inputFileOption.getFreshStreamReference());
+ 			  std::mutex mtx;
+ 			  vector<int> dummy(100);
+-			  std::for_each(std::execution::par, dummy.begin(),dummy.end(),[&i,&allowedVertices,&classes,&mtx,&connectivityThroughEdges](size_t t)
++			  tbb::parallel_for_each(dummy.begin(),dummy.end(),[&i,&allowedVertices,&classes,&mtx,&connectivityThroughEdges](size_t t)
+ 					  {
+ 				  std::cerr<<t<<"\n";
+ 				  while(auto s1=i.getNextString())
+@@ -185,7 +186,7 @@ public:
+ 		  ThreadSafeSequenceStreamIterator i(inputFileOption.getFreshStreamReference());
+ 		  std::mutex mtx;
+ 		  vector<int> dummy(100);
+-		  std::for_each(std::execution::par, dummy.begin(),dummy.end(),[&i,&I,&classToIndex,&allowedVertices,&classes,&mtx](size_t t)
++		  tbb::parallel_for_each(dummy.begin(),dummy.end(),[&i,&I,&classToIndex,&allowedVertices,&classes,&mtx](size_t t)
+ 				  {
+ 			  std::cerr<<t<<"\n";
+ 			  while(auto s1=i.getNextString())
+diff --git a/src/app_processcomplex.cpp b/src/app_processcomplex.cpp
+--- a/src/app_processcomplex.cpp
++++ b/src/app_processcomplex.cpp
+@@ -14,7 +14,7 @@
+ #include <sstream>
+ #include <mutex>
+ #include <thread>
+-#include <execution>
++#include <tbb/parallel_for_each.h>
+ #include "parser.h"
+ #include "printer.h"
+ #include "polynomial.h"
+@@ -225,7 +225,7 @@ if(0)	  {
+ 			ThreadSafeSequenceStreamIterator i(inputFileOption.getFreshStreamReference(),true);
+ 			  std::mutex mtx;
+ 			  vector<int> dummy(100);
+-			  std::for_each(std::execution::par, dummy.begin(),dummy.end(),[&](size_t t)
++			  tbb::parallel_for_each(dummy.begin(),dummy.end(),[&](size_t t)
+ 					  {
+ 			while(auto s1=i.getNextString())
+ 			{
+diff --git a/src/app_tropicalprevariety.cpp b/src/app_tropicalprevariety.cpp
+--- a/src/app_tropicalprevariety.cpp
++++ b/src/app_tropicalprevariety.cpp
+@@ -11,6 +11,7 @@
+ #include <iostream>
+ #include <fstream>
+ #include <stdlib.h>
++#include <tbb/parallel_for_each.h>
+ #include "parser.h"
+ #include "printer.h"
+ #include "polynomial.h"
+@@ -219,7 +220,7 @@ if(optionRestrictToHalfOpenCones.getValue())
+ 	  std::mutex mtx;
+ 	  vector<int> dummy(100);
+ 	  std::atomic<int> c2=count;
+-	  std::for_each(std::execution::par, dummy.begin(),dummy.end(),[this,&useValuation,&n,&ret,&c2,&mtx](size_t t)
++	  tbb::parallel_for_each(dummy.begin(),dummy.end(),[this,&useValuation,&n,&ret,&c2,&mtx](size_t t)
+ 			  {
+ 		  	  while(c2>0 && !ssi->eof())
+ 		  		  {
+diff --git a/src/gfanlib_hypersurfaceintersection.cpp b/src/gfanlib_hypersurfaceintersection.cpp
+--- a/src/gfanlib_hypersurfaceintersection.cpp
++++ b/src/gfanlib_hypersurfaceintersection.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include <mutex>
+ #include <thread>
+-#include <execution>
++#include <tbb/parallel_for_each.h>
+ #include "gfanlib_hypersurfaceintersection.h"
+ #include "gfanlib_paralleltraverser.h"
+ #include "gfanlib_memoryresource.h"
+@@ -435,7 +435,7 @@ namespace gfan{
+ 
+ 		vector<int> dummy(100);
+ 		mutex mtx;
+-		std::for_each(std::execution::par, dummy.begin(),dummy.end(),[&](size_t t)
++		tbb::parallel_for_each(dummy.begin(),dummy.end(),[&](size_t t)
+ 			{
+ 			StackResource localStackResource1(20160000);
+ 			StackResource localStackResource2(20160000);
diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index 4e9cbda1c691..eb5d726b4c6d 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -6,42 +6,38 @@
   gmp,
   mpir,
   cddlib,
+  onetbb,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gfan";
-  version = "0.7";
+  version = "0.8beta";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://home.math.au.dk/jensen/software/gfan/gfan${finalAttrs.version}.tar.gz";
-    hash = "sha256-q4M3V+Hk1KmGYvSqaROUAT6poib2QWuPhWU1bW/MmJ4=";
+    hash = "sha256-+niE5fMXxQ+PtPN7z11Bnw/V97kNYDc0nRlX6nPOu+4=";
   };
 
   patches = [
     ./gfan-0.6.2-cddlib-prefix.patch
-    (fetchpatch {
-      name = "cstdint.patch";
-      url = "https://salsa.debian.org/math-team/gfan/-/raw/6bb6bc3dd517b3c26fbcb76bfdc47f04d1978007/debian/patches/cstdint.patch";
-      hash = "sha256-ALD8Exe2SW8TZg0hIfhvUuiEbbT3Sk7v+oLnNsYA8hs=";
-    })
   ]
   ++ lib.optionals (stdenv.cc.isClang) [
+    ./gfan-0.8beta-libcxx-threading.patch
     (fetchpatch {
       name = "clang-fix-miscompilation.patch";
       url = "https://raw.githubusercontent.com/sagemath/sage/eea1f59394a5066e9acd8ae39a90302820914ee3/build/pkgs/gfan/patches/nodel.patch";
       hash = "sha256-RrncSgFyrBIk/Bwe3accxiJ2rpOSJKQ84cV/uBvQsDc=";
     })
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-    # On macOS, we need to address differences in int64_t types and remove the
-    # "experimental/" library and namespace prefixes as well as references to
-    # std::execution.
-    ./gfan-0.7-macos.patch
   ];
 
-  postPatch = lib.optionalString stdenv.cc.isClang ''
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'UNAME_S := $(shell uname -s)' 'UNAME_S := "nix"' \
+      --replace-fail "-march=native" ""
+  ''
+  + lib.optionalString stdenv.cc.isClang ''
     substituteInPlace Makefile --replace-fail "-fno-guess-branch-probability" "" \
       --replace-fail "-finline-limit=1000" ""
 
@@ -59,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     mpir
     cddlib
+    onetbb
   ];
   enableParallelBuilding = true;
   hardeningDisable = [ "libcxxhardeningfast" ];
