From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] cmake: add `sysctl(8)` to the Darwin/BSD paths patch
Date: Thu, 11 Sep 2025 19:52:07 +0000
Message-ID: <442167.patch.b59cc4ca3e1d@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/b59cc4ca3e1d50e70d9384b22eb5f8aff8fbec47
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used for determining core count and Apple Silicon stuff.

Also drop unnecessary `@ps@` replacements in `#elif` branches that
aren’t taken, and correct a comment about `ps(1)` being in the Linux
`stdenv`, since… it does not appear to be.
---
 .../cm/cmake/darwin-bsd-binary-paths.patch    | 79 +++++++++++++++++++
 .../cm/cmake/darwin-bsd-ps-abspath.patch      | 43 ----------
 pkgs/by-name/cm/cmake/package.nix             | 13 +--
 3 files changed, 87 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
 delete mode 100644 pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch

diff --git a/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch b/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
new file mode 100644
index 000000000000..b7917467f2f0
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
@@ -0,0 +1,79 @@
+diff --git a/Modules/CMakeDetermineSystem.cmake b/Modules/CMakeDetermineSystem.cmake
+index dc26258eac..dd8d30e3d9 100644
+--- a/Modules/CMakeDetermineSystem.cmake
++++ b/Modules/CMakeDetermineSystem.cmake
+@@ -68,7 +68,7 @@
+       endif()
+       if(_CMAKE_APPLE_SILICON_PROCESSOR)
+         if(";${_CMAKE_APPLE_SILICON_PROCESSOR};" MATCHES "^;(arm64|x86_64);$")
+-          execute_process(COMMAND sysctl -q hw.optional.arm64
++          execute_process(COMMAND @sysctl@ -q hw.optional.arm64
+             OUTPUT_VARIABLE _sysctl_stdout
+             ERROR_VARIABLE _sysctl_stderr
+             RESULT_VARIABLE _sysctl_result
+diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
+index 31dd4346b1..7c4f123a1d 100644
+--- a/Modules/Platform/Darwin-Initialize.cmake
++++ b/Modules/Platform/Darwin-Initialize.cmake
+@@ -28,7 +28,7 @@
+ if(NOT CMAKE_CROSSCOMPILING AND
+    CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND
+    CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(arm64|x86_64)$")
+-  execute_process(COMMAND sysctl -q hw.optional.arm64
++  execute_process(COMMAND @sysctl@ -q hw.optional.arm64
+     OUTPUT_VARIABLE _sysctl_stdout
+     ERROR_VARIABLE _sysctl_stderr
+     RESULT_VARIABLE _sysctl_result
+diff --git a/Modules/ProcessorCount.cmake b/Modules/ProcessorCount.cmake
+index 260b6631c0..ffb8fcd8d2 100644
+--- a/Modules/ProcessorCount.cmake
++++ b/Modules/ProcessorCount.cmake
+@@ -87,8 +87,7 @@
+ 
+   if(NOT count)
+     # Mac, FreeBSD, OpenBSD (systems with sysctl):
+-    find_program(ProcessorCount_cmd_sysctl sysctl
+-      PATHS /usr/sbin /sbin)
++    set(ProcessorCount_cmd_sysctl @sysctl@)
+     mark_as_advanced(ProcessorCount_cmd_sysctl)
+     if(ProcessorCount_cmd_sysctl)
+       execute_process(COMMAND ${ProcessorCount_cmd_sysctl} -n hw.ncpu
+diff --git a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
+index a918b8d9a7..36145707e1 100644
+--- a/Source/kwsys/ProcessUNIX.c
++++ b/Source/kwsys/ProcessUNIX.c
+@@ -2503,7 +2503,7 @@
+    have two integers to store: the pid and then the ppid.  */
+ #if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__) ||       \
+   defined(__OpenBSD__) || defined(__GLIBC__) || defined(__GNU__)
+-#  define KWSYSPE_PS_COMMAND "ps axo pid,ppid"
++#  define KWSYSPE_PS_COMMAND "@ps@ axo pid,ppid"
+ #  define KWSYSPE_PS_FORMAT "%d %d\n"
+ #elif defined(__sun) && (defined(__SVR4) || defined(__svr4__)) /* Solaris */
+ #  define KWSYSPE_PS_COMMAND "ps -e -o pid,ppid"
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index 0a7cc380c3..9923dc4ab9 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -3876,7 +3876,7 @@
+   long long memUsed = 0;
+   pid_t pid = getpid();
+   std::ostringstream oss;
+-  oss << "ps -o rss= -p " << pid;
++  oss << "@ps@ -o rss= -p " << pid;
+   FILE* file = popen(oss.str().c_str(), "r");
+   if (!file) {
+     return -1;
+diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
+index 33bb304cf7..7dbda40a81 100644
+--- a/Tests/CMakeLists.txt
++++ b/Tests/CMakeLists.txt
+@@ -216,7 +216,7 @@
+   endif()
+ 
+   if(CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND NOT DEFINED CMake_TEST_APPLE_SILICON)
+-    execute_process(COMMAND sysctl -q hw.optional.arm64
++    execute_process(COMMAND @sysctl@ -q hw.optional.arm64
+       OUTPUT_VARIABLE _sysctl_stdout
+       ERROR_VARIABLE  _sysctl_stderr
+       RESULT_VARIABLE _sysctl_result
diff --git a/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch b/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch
deleted file mode 100644
index 50ebc7c81dfd..000000000000
--- a/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-diff --git a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
-index ce6bb7b9cf..9ffc32f039 100644
---- a/Source/kwsys/ProcessUNIX.c
-+++ b/Source/kwsys/ProcessUNIX.c
-@@ -2501,20 +2501,20 @@ static pid_t kwsysProcessFork(kwsysProcess* cp,
-    have two integers to store: the pid and then the ppid.  */
- #if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__) ||       \
-   defined(__OpenBSD__) || defined(__GLIBC__) || defined(__GNU__)
--#  define KWSYSPE_PS_COMMAND "ps axo pid,ppid"
-+#  define KWSYSPE_PS_COMMAND "@ps@ axo pid,ppid"
- #  define KWSYSPE_PS_FORMAT "%d %d\n"
- #elif defined(__sun) && (defined(__SVR4) || defined(__svr4__)) /* Solaris */
--#  define KWSYSPE_PS_COMMAND "ps -e -o pid,ppid"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -e -o pid,ppid"
- #  define KWSYSPE_PS_FORMAT "%d %d\n"
- #elif defined(__hpux) || defined(__sun__) || defined(__sgi) ||                \
-   defined(_AIX) || defined(__sparc)
--#  define KWSYSPE_PS_COMMAND "ps -ef"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -ef"
- #  define KWSYSPE_PS_FORMAT "%*s %d %d %*[^\n]\n"
- #elif defined(__QNX__)
--#  define KWSYSPE_PS_COMMAND "ps -Af"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -Af"
- #  define KWSYSPE_PS_FORMAT "%*d %d %d %*[^\n]\n"
- #elif defined(__CYGWIN__)
--#  define KWSYSPE_PS_COMMAND "ps aux"
-+#  define KWSYSPE_PS_COMMAND "@ps@ aux"
- #  define KWSYSPE_PS_FORMAT "%d %d %*[^\n]\n"
- #endif
- 
-diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
-index aca032459e..093c9aac0c 100644
---- a/Source/kwsys/SystemInformation.cxx
-+++ b/Source/kwsys/SystemInformation.cxx
-@@ -3850,7 +3850,7 @@ long long SystemInformationImplementation::GetProcMemoryUsed()
-   long long memUsed = 0;
-   pid_t pid = getpid();
-   std::ostringstream oss;
--  oss << "ps -o rss= -p " << pid;
-+  oss << "@ps@ -o rss= -p " << pid;
-   FILE* file = popen(oss.str().c_str(), "r");
-   if (!file) {
-     return -1;
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 9880ae6f3d5f..b604c1f4691c 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -13,6 +13,7 @@
   openssl,
   pkg-config,
   ps,
+  sysctl,
   rhash,
   sphinx,
   texinfo,
@@ -69,12 +70,14 @@ stdenv.mkDerivation (finalAttrs: {
       vm_stat = lib.getExe' darwin.system_cmds "vm_stat";
     })
   ]
-  # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
-  ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) (
-    replaceVars ./darwin-bsd-ps-abspath.patch {
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
+    (replaceVars ./darwin-bsd-binary-paths.patch {
+      # `ps(1)` is theoretically used on Linux too, but only when
+      # `/proc` is inaccessible, so we can skip the dependency.
       ps = lib.getExe ps;
-    }
-  )
+      sysctl = lib.getExe sysctl;
+    })
+  ]
   ++ [
     # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/11134
     ./fix-curl-8.16.patch
