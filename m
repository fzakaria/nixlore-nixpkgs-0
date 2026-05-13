From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] rocmPackages.rocprofiler-sdk: fix segfault when importing torch
Date: Wed, 13 May 2026 21:23:48 +0000
Message-ID: <519925.patch.27654d5863de@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925/commits/27654d5863de1ed8eea01a9e8ec72d355a5cf1fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luna Nova <git@lunnova.dev>
---
 ...ocprofiler-sdk-guard-ompt-auto-start.patch | 50 +++++++++++++++++++
 .../rocm-modules/rocprofiler-sdk/default.nix  |  7 +++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch

diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
new file mode 100644
index 000000000000..147d79483318
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
@@ -0,0 +1,50 @@
+From 502d2df0ddd84f0f2fa718b9a02ee0f01f36dac1 Mon Sep 17 00:00:00 2001
+From: Luna Nova <git@lunnova.dev>
+Date: Tue, 2 Jun 2026 01:31:05 -0700
+Subject: [PATCH] [rocprofiler-sdk] don't auto-start OMPT tool before glog is
+ initialized
+
+The OpenMP runtime resolves its weak ompt_start_tool to the strong symbol we
+export and calls it during OpenMP init. That can fire from an unrelated
+library's constructor (observed: OpenBLAS calling omp_get_num_places) while
+librocprofiler-sdk is still being dlopen'd. init_logging() then dereferences
+glog's gflags FLAGS_vmodule, whose backing pointer is still null until glog's
+static initializers run, and the process segfaults on `import torch`.
+
+The init order is not reliably fixable from here: a dependency cycle among the
+ROCm libraries makes the loader run our constructors before libglog's, so a
+flag set by our own constructor does not imply glog is ready. Instead gate the
+tool start on glog itself, by testing whether gflags has populated FLAGS_vmodule
+yet; reading the raw pointer is safe even before construction. It is read via an
+asm label because the gflags header only exposes it as a reference, which the
+compiler assumes is never null. Declining (nullptr) when glog is not yet ready
+is a valid OMPT "no tool" response; deliberate profiling (rocprofv3 preloads the
+tool early, before such constructors) is unaffected.
+---
+ source/lib/rocprofiler-sdk/ompt.cpp | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
+index a9ccc57..3231087 100644
+--- a/source/lib/rocprofiler-sdk/ompt.cpp
++++ b/source/lib/rocprofiler-sdk/ompt.cpp
+@@ -199,6 +199,8 @@ finalize_ompt()
+ }  // namespace ompt
+ }  // namespace rocprofiler
+
++extern void* const rocprofiler_glog_vmodule_flag asm("_ZN3fLS13FLAGS_vmoduleB5cxx11E");
++
+ extern "C" {
+
+ rocprofiler_status_t
+@@ -245,6 +247,8 @@ ompt_start_tool(unsigned int omp_version, const char* runtime_version) ROCPROFIL
+ ompt_start_tool_result_t*
+ ompt_start_tool(unsigned int omp_version, const char* runtime_version)
+ {
++    if(rocprofiler_glog_vmodule_flag == nullptr) return nullptr;
++
+     ::rocprofiler::registration::init_logging();
+     ::rocprofiler::registration::initialize();
+     return rocprofiler_ompt_start_tool(omp_version, runtime_version);
+--
+2.54.0
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
index eef20eb51927..5806bc23c40f 100644
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
@@ -135,6 +135,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch
     ./0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch
     ./0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch
+    # Prevent a segfault on `import torch` (and other consumers that link
+    # librocprofiler-sdk for tracing) when OpenMP auto-discovers our
+    # ompt_start_tool before glog is initialized. Upstream incidentally fixes
+    # this by dropping glog in rocm-systems d80117889b3f
+    # "[rocprofiler-sdk] Migrate from glog to Abseil Logging (#4668)", which
+    # is too invasive (40 files + new abseil submodule) to backport.
+    ./0009-rocprofiler-sdk-guard-ompt-auto-start.patch
   ];
 
   postPatch = ''
