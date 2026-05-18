From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto: init at v55.1
Date: Mon, 18 May 2026 08:44:03 +0000
Message-ID: <521498.patch.5b86230285c3@nixpkgs.nixlore.dev>
In-Reply-To: <521498@nixpkgs.nixlore.dev>
References: <521498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521498/commits/5b86230285c33bc5b32c7c9237f1a67ea0f059e9
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   5 +
 .../pe/perfetto/0001-Fix-musl-build.patch     |  63 +++++++
 ...c-for-finding-Clang-resource-directo.patch |  44 +++++
 ...f-allocate-Unwinder-on-the-heap-5871.patch |  31 ++++
 ...assing-Werror-in-non-hermetic-builds.patch |  32 ++++
 pkgs/by-name/pe/perfetto/package.nix          | 163 ++++++++++++++++++
 6 files changed, 338 insertions(+)
 create mode 100644 pkgs/by-name/pe/perfetto/0001-Fix-musl-build.patch
 create mode 100644 pkgs/by-name/pe/perfetto/0001-gn-Simplify-logic-for-finding-Clang-resource-directo.patch
 create mode 100644 pkgs/by-name/pe/perfetto/0001-perf-allocate-Unwinder-on-the-heap-5871.patch
 create mode 100644 pkgs/by-name/pe/perfetto/0002-gn-Stop-passing-Werror-in-non-hermetic-builds.patch
 create mode 100644 pkgs/by-name/pe/perfetto/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e0c716221da..552ddd66de0b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21202,6 +21202,11 @@
     githubId = 943430;
     name = "David Hagege";
   };
+  pcc = {
+    name = "Peter Collingbourne";
+    github = "pcc";
+    githubId = 425024;
+  };
   pdg137 = {
     name = "Paul Grayson";
     github = "pdg137";
diff --git a/pkgs/by-name/pe/perfetto/0001-Fix-musl-build.patch b/pkgs/by-name/pe/perfetto/0001-Fix-musl-build.patch
new file mode 100644
index 000000000000..2ba68dc65015
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/0001-Fix-musl-build.patch
@@ -0,0 +1,63 @@
+From 2276748d353a8bf0b2f6fe9f07eedad8dd6e1739 Mon Sep 17 00:00:00 2001
+From: Peter Collingbourne <peter@pcc.me.uk>
+Date: Fri, 15 May 2026 23:48:47 -0700
+Subject: [PATCH] Fix musl build
+
+Upgrade libbase and logging to versions that support musl, and force
+include a polyfill for TEMP_FAILURE_RETRY when building libunwindstack.
+---
+ buildtools/BUILD.gn      | 13 +++++++++++--
+ tools/install-build-deps |  4 ++--
+ 2 files changed, 13 insertions(+), 4 deletions(-)
+
+diff --git a/buildtools/BUILD.gn b/buildtools/BUILD.gn
+index a5e504df05..f441d92df8 100644
+--- a/buildtools/BUILD.gn
++++ b/buildtools/BUILD.gn
+@@ -1974,7 +1974,6 @@ source_set("libunwindstack") {
+   ]
+   if (!is_android) {
+     sources += [
+-      "android-libbase/liblog_symbols.cpp",
+       "android-libbase/logging.cpp",
+       "android-libbase/threads.cpp",
+       "android-logging/liblog/logger_write.cpp",
+@@ -1994,7 +1993,17 @@ source_set("libunwindstack") {
+     "//gn/standalone:extra_warnings",
+     "//gn/standalone:visibility_hidden",
+   ]
+-  cflags = [ "-DFAKE_LOG_DEVICE=1" ]
++  cflags = [
++    "-DFAKE_LOG_DEVICE=1",
++
++    # android-unwinding/libunwindstack/Memory.cpp uses the macro
++    # TEMP_FAILURE_RETRY which is only defined in bionic and glibc.
++    # To fix the musl build, force include libbase's polyfill header.
++    # Android's musl build succeeds because of a separate polyfill:
++    # https://cs.android.com/android/platform/superproject/+/android-latest-release:external/musl/android/include/unistd.h;bpv=1
++    "-include",
++    "android-base/macros.h",
++  ]
+   if (!is_win) {
+     cflags += [
+       "-Wno-deprecated-declarations",
+diff --git a/tools/install-build-deps b/tools/install-build-deps
+index d2525465f1..df9b2cb930 100755
+--- a/tools/install-build-deps
++++ b/tools/install-build-deps
+@@ -282,10 +282,10 @@ BUILD_DEPS_HOST = [
+         '4b59ea8471e89d01300481a92de3230b79b6d7c7', 'all', 'all'),
+     Dependency('buildtools/android-logging',
+                'https://android.googlesource.com/platform/system/logging.git',
+-               '7b36b566c9113fc703d68f76e8f40c0c2432481c', 'all', 'all'),
++               'da4d6df49d1d6c971be508dcde18e8b00bb74581', 'all', 'all'),
+     Dependency('buildtools/android-libbase',
+                'https://android.googlesource.com/platform/system/libbase.git',
+-               '78f1c2f83e625bdf66d55b48bdb3a301c20d2fb3', 'all', 'all'),
++               '18c2bd4f3607cb300bb96e543df91dfdda6a9655', 'all', 'all'),
+     Dependency(
+         'buildtools/android-libprocinfo',
+         'https://android.googlesource.com/platform/system/libprocinfo.git',
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/pe/perfetto/0001-gn-Simplify-logic-for-finding-Clang-resource-directo.patch b/pkgs/by-name/pe/perfetto/0001-gn-Simplify-logic-for-finding-Clang-resource-directo.patch
new file mode 100644
index 000000000000..9b8367bea15f
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/0001-gn-Simplify-logic-for-finding-Clang-resource-directo.patch
@@ -0,0 +1,44 @@
+From f6f9f235e1414d83398cdf11e3970aeb06808e8b Mon Sep 17 00:00:00 2001
+From: Peter Collingbourne <peter@pcc.me.uk>
+Date: Sat, 16 May 2026 00:50:56 -0700
+Subject: [PATCH 1/2] gn: Simplify logic for finding Clang resource directory
+
+This code was using a convoluted way of determining the resource directory
+that doesn't always work (for example, the resource directory is not
+guaranteed to have a /clang/ component). Replace it with a call to
+`clang -print-resource-dir`.
+---
+ gn/standalone/toolchain/linux_find_llvm.py | 17 +++++------------
+ 1 file changed, 5 insertions(+), 12 deletions(-)
+
+diff --git a/gn/standalone/toolchain/linux_find_llvm.py b/gn/standalone/toolchain/linux_find_llvm.py
+index 6d895e4965..fe80cbeeee 100755
+--- a/gn/standalone/toolchain/linux_find_llvm.py
++++ b/gn/standalone/toolchain/linux_find_llvm.py
+@@ -46,18 +46,11 @@ def main():
+   for clang in candidate_clangs():
+     if shutil.which(clang) is None:
+       continue
+-    res = subprocess.check_output([clang, '-print-search-dirs']).decode("utf-8")
+-    for line in res.splitlines():
+-      if not line.startswith('libraries:'):
+-        continue
+-      libs = line.split('=', 1)[1].split(':')
+-      for lib in libs:
+-        if '/clang/' not in lib or not os.path.isdir(lib + '/lib'):
+-          continue
+-        print(os.path.abspath(lib))
+-        print(clang)
+-        print(clang.replace('clang', 'clang++'))
+-        return 0
++    res = subprocess.check_output([clang, '-print-resource-dir']).decode("utf-8")
++    print(os.path.abspath(res.splitlines()[0]))
++    print(clang)
++    print(clang.replace('clang', 'clang++'))
++    return 0
+   print('Could not find the LLVM lib dir')
+   return 1
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/pe/perfetto/0001-perf-allocate-Unwinder-on-the-heap-5871.patch b/pkgs/by-name/pe/perfetto/0001-perf-allocate-Unwinder-on-the-heap-5871.patch
new file mode 100644
index 000000000000..f085046d4731
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/0001-perf-allocate-Unwinder-on-the-heap-5871.patch
@@ -0,0 +1,31 @@
+From d9d1729cd5720115bd4e155df906032447f24c0b Mon Sep 17 00:00:00 2001
+From: Peter Collingbourne <peter@pcc.me.uk>
+Date: Fri, 15 May 2026 06:24:51 -0700
+Subject: [PATCH] perf: allocate Unwinder on the heap (#5871)
+
+The size of the Unwinder object exceeds musl's per-thread stack size of
+128KiB, leading to a crash. Fix it by allocating the object on the heap.
+---
+ src/profiling/perf/unwinding.h | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/src/profiling/perf/unwinding.h b/src/profiling/perf/unwinding.h
+index 727a772f79..50b4107711 100644
+--- a/src/profiling/perf/unwinding.h
++++ b/src/profiling/perf/unwinding.h
+@@ -316,9 +316,10 @@ class UnwinderHandle {
+                                         Unwinder*)> initializer,
+                      Unwinder::Delegate* delegate) {
+     base::MaybeLockFreeTaskRunner task_runner;
+-    Unwinder unwinder(delegate, &task_runner);
++    // Can't use make_unique because ctor is private.
++    std::unique_ptr<Unwinder> unwinder(new Unwinder(delegate, &task_runner));
+     task_runner.PostTask(
+-        std::bind(std::move(initializer), &task_runner, &unwinder));
++        std::bind(std::move(initializer), &task_runner, unwinder.get()));
+     task_runner.Run();
+   }
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/pe/perfetto/0002-gn-Stop-passing-Werror-in-non-hermetic-builds.patch b/pkgs/by-name/pe/perfetto/0002-gn-Stop-passing-Werror-in-non-hermetic-builds.patch
new file mode 100644
index 000000000000..68e7f4f1c327
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/0002-gn-Stop-passing-Werror-in-non-hermetic-builds.patch
@@ -0,0 +1,32 @@
+From 893ecf6d8c14d74ab21e5aa87dd08e3824725a69 Mon Sep 17 00:00:00 2001
+From: Peter Collingbourne <peter@pcc.me.uk>
+Date: Sat, 16 May 2026 01:01:20 -0700
+Subject: [PATCH 2/2] gn: Stop passing -Werror in non-hermetic builds
+
+Passing -Werror when the compiler version is not
+controlled is considered a bad practice. See e.g.
+https://blog.schmorp.de/2016-02-27-tidbits-for-the-love-of-god-dont-use-werror.html
+
+Therefore, stop doing so in non-hermetic builds.
+---
+ gn/standalone/BUILD.gn | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/gn/standalone/BUILD.gn b/gn/standalone/BUILD.gn
+index d5c685a03a..7ecaae6002 100644
+--- a/gn/standalone/BUILD.gn
++++ b/gn/standalone/BUILD.gn
+@@ -267,8 +267,8 @@ config("default") {
+     ]
+   }
+ 
+-  # Treat warnings as errors, but give up on fuzzer builds.
+-  if (!is_fuzzer) {
++  # Treat warnings as errors, but give up on fuzzer and non-hermetic builds.
++  if (!is_fuzzer && is_hermetic_clang) {
+     if (is_win) {
+       cflags += [ "/WX" ]
+     } else {
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
new file mode 100644
index 000000000000..bfb70bc843a8
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -0,0 +1,163 @@
+{
+  fetchFromGitHub,
+  fetchgit,
+  gcc,
+  gn,
+  lib,
+  ninja,
+  pkgsBuildBuild,
+  python3,
+  clangStdenv,
+}:
+let
+  abseil-cpp = fetchFromGitHub {
+    owner = "abseil";
+    repo = "abseil-cpp";
+    rev = "20250512.1";
+    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
+  };
+  android-core = fetchgit {
+    url = "https://android.googlesource.com/platform/system/core.git";
+    rev = "9e6cef7f07d8c11b3ea820938aeb7ff2e9dbaa52";
+    hash = "sha256-jwqwPCy8+l0THSQNMQCFGoa7fRzE0Ry4EspQiz3EG6g=";
+  };
+  android-libbase = fetchgit {
+    url = "https://android.googlesource.com/platform/system/libbase.git";
+    rev = "18c2bd4f3607cb300bb96e543df91dfdda6a9655";
+    hash = "sha256-zxMxHUccmcE92/cro/S1FiekS9XhP8l87ItVSJzU2cc=";
+  };
+  android-libprocinfo = fetchgit {
+    url = "https://android.googlesource.com/platform/system/libprocinfo.git";
+    rev = "fd214c13ededecae97a3b15b5fccc8925a749a84";
+    hash = "sha256-basj7wEo35oFHpeiyflxd/HNodzo5vInep1WMInp7Vg=";
+  };
+  android-logging = fetchgit {
+    url = "https://android.googlesource.com/platform/system/logging.git";
+    rev = "da4d6df49d1d6c971be508dcde18e8b00bb74581";
+    hash = "sha256-mFylFFUEY8CmydIJPISAI41x3d0RxLtwGapGdNSucKE=";
+  };
+  android-unwinding = fetchgit {
+    url = "https://android.googlesource.com/platform/system/unwinding.git";
+    rev = "4b59ea8471e89d01300481a92de3230b79b6d7c7";
+    hash = "sha256-zpZfzUTmuRt4Fm75mzo/MnKm8+sMmoTObauVlTwwUoo=";
+  };
+  bionic = fetchgit {
+    url = "https://android.googlesource.com/platform/bionic.git";
+    rev = "a0d0355105cb9d4a4b5384897448676133d7b8e2";
+    hash = "sha256-AcJSu2iQ+sUMmGQjxmZVva2ApFWzcC6CA6wmZn9yqjY=";
+  };
+  lzma = fetchgit {
+    url = "https://android.googlesource.com/platform/external/lzma.git";
+    rev = "7851dce6f4ca17f5caa1c93a4e0a45686b1d56c3";
+    hash = "sha256-VLqGciCmUUjGpGgKgVkzOZ7odnSUuU/3Gz8Y6V+cAWU=";
+  };
+  protobuf = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protobuf";
+    rev = "v31.1";
+    hash = "sha256-E8q8XupOXoCFpXyGNHArfBmVm6ebfDgaJlJyvMqpveU=";
+  };
+  re2 = fetchFromGitHub {
+    owner = "google";
+    repo = "re2";
+    rev = "927f5d53caf8111721e734cf24724686bb745f55";
+    hash = "sha256-0J1HVk+eR7VN0ymucW9dNlT36j16XIfCzcs1EVyEIEU=";
+  };
+  zlib = fetchgit {
+    url = "https://chromium.googlesource.com/chromium/src/third_party/zlib.git";
+    rev = "6f9b4e61924021237d474569027cfb8ac7933ee6";
+    hash = "sha256-uAQHAAA400hGEqsqHA6mt+SttSpY0km/GG26aUsCzqo=";
+  };
+  zstd = fetchgit {
+    url = "https://android.googlesource.com/platform/external/zstd.git";
+    rev = "77211fcc5e08c781734a386402ada93d0d18d093";
+    hash = "sha256-3RMhCoK4TSQTxRNAUdf7z/NU5TWlU0B4ZkQzGUPmnec=";
+  };
+in
+clangStdenv.mkDerivation (finalAttrs: rec {
+  pname = "perfetto";
+  version = "v55.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "perfetto";
+    rev = version;
+    hash = "sha256-Sjqy4Cp1ASz1ZBi7eG3/XvJVq64VJXRxoRmiGjIJod8=";
+  };
+
+  nativeBuildInputs = [
+    pkgsBuildBuild.clangStdenv.cc
+    gn
+    ninja
+    python3
+  ];
+
+  patches = [
+    # https://github.com/google/perfetto/pull/5871
+    ./0001-perf-allocate-Unwinder-on-the-heap-5871.patch
+    # https://github.com/google/perfetto/pull/5914
+    ./0001-Fix-musl-build.patch
+    # https://github.com/google/perfetto/pull/5915
+    ./0001-gn-Simplify-logic-for-finding-Clang-resource-directo.patch
+    # https://github.com/google/perfetto/pull/5916
+    ./0002-gn-Stop-passing-Werror-in-non-hermetic-builds.patch
+  ];
+
+  postPatch = ''
+    ln -s ${abseil-cpp} buildtools/abseil-cpp
+    ln -s ${android-core} buildtools/android-core
+    ln -s ${android-libbase} buildtools/android-libbase
+    ln -s ${android-libprocinfo} buildtools/android-libprocinfo
+    ln -s ${android-logging} buildtools/android-logging
+    ln -s ${android-unwinding} buildtools/android-unwinding
+    ln -s ${bionic} buildtools/bionic
+    ln -s ${lzma} buildtools/lzma
+    ln -s ${protobuf} buildtools/protobuf
+    ln -s ${re2} buildtools/re2
+    ln -s ${zlib} buildtools/zlib
+    ln -s ${zstd} buildtools/zstd
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+    gn gen out --args='
+      is_debug=false
+      is_hermetic_clang=false
+      use_custom_libcxx=false
+      skip_buildtools_check=true
+      ${lib.optionalString (clangStdenv.buildPlatform != clangStdenv.hostPlatform) ''
+        target_triplet="${clangStdenv.hostPlatform.config}"
+        target_ar="${clangStdenv.hostPlatform.config}-ar"
+        target_cc="${clangStdenv.hostPlatform.config}-clang"
+        target_cxx="${clangStdenv.hostPlatform.config}-clang++"
+        target_strip="${clangStdenv.hostPlatform.config}-strip"
+      ''}
+    '
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ninja -C out tracebox
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp out/tracebox $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Performance instrumentation and logging framework";
+    homepage = "https://perfetto.dev/";
+    downloadPage = "https://github.com/google/perfetto";
+    license = lib.licenses.asl20;
+    mainProgram = "tracebox";
+    maintainers = [ lib.maintainers.pcc ];
+    platforms = lib.platforms.all;
+  };
+})
