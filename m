From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gperftools: avoid pthread benchmarks on MinGW
Date: Fri, 02 Jan 2026 16:14:12 +0000
Message-ID: <476270.patch.59b4ef94e154@nixpkgs.nixlore.dev>
In-Reply-To: <476270@nixpkgs.nixlore.dev>
References: <476270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476270/commits/59b4ef94e1546f3420d17a16548637a56090aace
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The benchmark sources unconditionally include <pthread.h> and are not gated
for MinGW builds.

Apply ./mingw-disable-benchmarks.patch on MinGW to skip building the
benchmark programs (the core library remains buildable).
---
 .../gperftools/mingw-disable-benchmarks.patch | 21 +++++++++++++++++++
 pkgs/by-name/gp/gperftools/package.nix        |  3 +++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/gp/gperftools/mingw-disable-benchmarks.patch

diff --git a/pkgs/by-name/gp/gperftools/mingw-disable-benchmarks.patch b/pkgs/by-name/gp/gperftools/mingw-disable-benchmarks.patch
new file mode 100644
index 000000000000..647faee4ec47
--- /dev/null
+++ b/pkgs/by-name/gp/gperftools/mingw-disable-benchmarks.patch
@@ -0,0 +1,21 @@
+diff --git a/Makefile.am b/Makefile.am
+index 52d5e2b..62b8ae6 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -523,6 +523,8 @@ debugallocation_test_LDADD = libtcmalloc_debug.la libgtest.la
+ 
+ endif WITH_DEBUGALLOC
+ 
++if !MINGW
++
+ noinst_LTLIBRARIES += librun_benchmark.la
+ librun_benchmark_la_SOURCES = \
+ 	benchmark/run_benchmark.cc
+@@ -552,8 +554,7 @@ binary_trees_shared_SOURCES = benchmark/binary_trees.cc
+ binary_trees_shared_LDFLAGS = $(TCMALLOC_FLAGS) $(AM_LDFLAGS)
+ binary_trees_shared_LDADD = libtcmalloc_minimal.la
+ 
+-if !MINGW
+ if WITH_HEAP_PROFILER_OR_CHECKER
+ 
+ noinst_PROGRAMS += malloc_bench_shared_full
diff --git a/pkgs/by-name/gp/gperftools/package.nix b/pkgs/by-name/gp/gperftools/package.nix
index 5dc08804834a..a5888096c827 100644
--- a/pkgs/by-name/gp/gperftools/package.nix
+++ b/pkgs/by-name/gp/gperftools/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://src.fedoraproject.org/rpms/gperftools/raw/88ce8ee43a12b1a8146781a1b4d9abbd8df8af0e/f/gperftools-2.17-disable-generic-dynamic-tls.patch";
       hash = "sha256-IOLUf9mCEA+fVSJKU94akcnXTIm7+t+S9cjBHsEDwFA=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    ./mingw-disable-benchmarks.patch
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
