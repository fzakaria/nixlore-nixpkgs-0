From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cmake: build without zlib in early bootstrap
Date: Fri, 04 Dec 2026 17:51:28 +0000
Message-ID: <597588.patch.e089aeb1e57c@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/e089aeb1e57c719032e25de1e315e15a3b79be9e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cm/cmake/darwin-binary-paths.patch        | 48 -------------------
 .../cm/cmake/darwin-sw_vers-binary-path.patch | 39 +++++++++++++++
 .../cm/cmake/darwin-vm_stat-binary-path.patch | 13 +++++
 pkgs/by-name/cm/cmake/package.nix             | 28 +++++++----
 pkgs/stdenv/darwin/default.nix                |  5 ++
 5 files changed, 76 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/cm/cmake/darwin-binary-paths.patch
 create mode 100644 pkgs/by-name/cm/cmake/darwin-sw_vers-binary-path.patch
 create mode 100644 pkgs/by-name/cm/cmake/darwin-vm_stat-binary-path.patch

diff --git a/pkgs/by-name/cm/cmake/darwin-binary-paths.patch b/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
deleted file mode 100644
index cea6c95ed169..000000000000
--- a/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
-index c9c88b36f5..0b1fda27d7 100644
---- a/Modules/Platform/Darwin-Initialize.cmake
-+++ b/Modules/Platform/Darwin-Initialize.cmake
-@@ -290,7 +290,7 @@ endif()
- # CMAKE_OSX_DEPLOYMENT_TARGET
- 
- if(NOT CMAKE_CROSSCOMPILING)
--  execute_process(COMMAND sw_vers -productVersion
-+  execute_process(COMMAND @sw_vers@ -productVersion
-     OUTPUT_VARIABLE _CMAKE_HOST_OSX_VERSION
-     OUTPUT_STRIP_TRAILING_WHITESPACE
-     RESULT_VARIABLE _result)
-diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
-index 743c224437..173ceb0a64 100644
---- a/Source/kwsys/SystemInformation.cxx
-+++ b/Source/kwsys/SystemInformation.cxx
-@@ -3835,7 +3835,7 @@ long long SystemInformationImplementation::GetHostMemoryUsed()
-   }
-   char const* names[3] = { "Pages wired down:", "Pages active:", nullptr };
-   long long values[2] = { 0 };
--  int ierr = GetFieldsFromCommand("vm_stat", names, values);
-+  int ierr = GetFieldsFromCommand("@vm_stat@", names, values);
-   if (ierr) {
-     return -1;
-   }
-@@ -5506,7 +5506,7 @@ int SystemInformationImplementation::CallSwVers(char const* arg,
- {
- #ifdef __APPLE__
-   std::vector<char const*> args;
--  args.push_back("sw_vers");
-+  args.push_back("@sw_vers@");
-   args.push_back(arg);
-   args.push_back(nullptr);
-   ver = this->RunProcess(args);
-diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
-index 8020d96833..d32e6a6693 100644
---- a/Tests/CMakeLists.txt
-+++ b/Tests/CMakeLists.txt
-@@ -1977,7 +1977,7 @@ if(BUILD_TESTING)
-   if(CMake_TEST_XCODE_VERSION AND NOT CMake_TEST_XCODE_VERSION VERSION_LESS 5)
-     if(NOT CMake_TEST_XCTest_DEPLOYMENT_TARGET)
-       execute_process(
--        COMMAND sw_vers -productVersion
-+        COMMAND @sw_vers@ -productVersion
-         OUTPUT_VARIABLE OSX_VERSION
-         OUTPUT_STRIP_TRAILING_WHITESPACE
-         RESULT_VARIABLE _sw_vers_result
diff --git a/pkgs/by-name/cm/cmake/darwin-sw_vers-binary-path.patch b/pkgs/by-name/cm/cmake/darwin-sw_vers-binary-path.patch
new file mode 100644
index 000000000000..acbc2dd1fef7
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/darwin-sw_vers-binary-path.patch
@@ -0,0 +1,39 @@
+diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
+index c9c88b36f5..0b1fda27d7 100644
+--- a/Modules/Platform/Darwin-Initialize.cmake
++++ b/Modules/Platform/Darwin-Initialize.cmake
+@@ -290,7 +290,7 @@ endif()
+ # CMAKE_OSX_DEPLOYMENT_TARGET
+ 
+ if(NOT CMAKE_CROSSCOMPILING)
+-  execute_process(COMMAND sw_vers -productVersion
++  execute_process(COMMAND @sw_vers@ -productVersion
+     OUTPUT_VARIABLE _CMAKE_HOST_OSX_VERSION
+     OUTPUT_STRIP_TRAILING_WHITESPACE
+     RESULT_VARIABLE _result)
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index 743c224437..173ceb0a64 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -5506,7 +5506,7 @@ int SystemInformationImplementation::CallSwVers(char const* arg,
+ {
+ #ifdef __APPLE__
+   std::vector<char const*> args;
+-  args.push_back("sw_vers");
++  args.push_back("@sw_vers@");
+   args.push_back(arg);
+   args.push_back(nullptr);
+   ver = this->RunProcess(args);
+diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
+index 8020d96833..d32e6a6693 100644
+--- a/Tests/CMakeLists.txt
++++ b/Tests/CMakeLists.txt
+@@ -1977,7 +1977,7 @@ if(BUILD_TESTING)
+   if(CMake_TEST_XCODE_VERSION AND NOT CMake_TEST_XCODE_VERSION VERSION_LESS 5)
+     if(NOT CMake_TEST_XCTest_DEPLOYMENT_TARGET)
+       execute_process(
+-        COMMAND sw_vers -productVersion
++        COMMAND @sw_vers@ -productVersion
+         OUTPUT_VARIABLE OSX_VERSION
+         OUTPUT_STRIP_TRAILING_WHITESPACE
+         RESULT_VARIABLE _sw_vers_result
diff --git a/pkgs/by-name/cm/cmake/darwin-vm_stat-binary-path.patch b/pkgs/by-name/cm/cmake/darwin-vm_stat-binary-path.patch
new file mode 100644
index 000000000000..27b1db30128a
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/darwin-vm_stat-binary-path.patch
@@ -0,0 +1,13 @@
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index 743c224437..173ceb0a64 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -3835,7 +3835,7 @@ long long SystemInformationImplementation::GetHostMemoryUsed()
+   }
+   char const* names[3] = { "Pages wired down:", "Pages active:", nullptr };
+   long long values[2] = { 0 };
+-  int ierr = GetFieldsFromCommand("vm_stat", names, values);
++  int ierr = GetFieldsFromCommand("@vm_stat@", names, values);
+   if (ierr) {
+     return -1;
+   }
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 39110918fb8e..e6d4cceb1610 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -33,6 +33,9 @@
   useSharedLibraries ? (!isMinimalBuild && !stdenv.hostPlatform.isCygwin),
   uiToolkits ? [ ], # can contain "ncurses" and/or "qt5"
   buildDocs ? !(isMinimalBuild || (uiToolkits == [ ])),
+  # whether to patch in some darwin tool paths. this is undesirable in early
+  # bootstrap, as a few of these depend on cmakeMinimal.
+  patchDarwinToolPaths ? true,
   libsForQt5,
   gitUpdater,
 }:
@@ -71,19 +74,26 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (replaceVars ./darwin-binary-paths.patch {
+    (replaceVars ./darwin-sw_vers-binary-path.patch {
       sw_vers = lib.getExe' darwin.DarwinTools "sw_vers";
-      vm_stat = lib.getExe' darwin.system_cmds "vm_stat";
     })
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
-    (replaceVars ./darwin-bsd-binary-paths.patch {
-      # `ps(1)` is theoretically used on Linux too, but only when
-      # `/proc` is inaccessible, so we can skip the dependency.
-      ps = lib.getExe ps;
-      sysctl = lib.getExe sysctl;
+  ++ lib.optionals (patchDarwinToolPaths && stdenv.hostPlatform.isDarwin) [
+    (replaceVars ./darwin-vm_stat-binary-path.patch {
+      vm_stat = lib.getExe' darwin.system_cmds "vm_stat";
     })
   ]
+  ++
+    lib.optionals
+      (patchDarwinToolPaths && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD))
+      [
+        (replaceVars ./darwin-bsd-binary-paths.patch {
+          # `ps(1)` is theoretically used on Linux too, but only when
+          # `/proc` is inaccessible, so we can skip the dependency.
+          ps = lib.getExe ps;
+          sysctl = lib.getExe sysctl;
+        })
+      ]
   ++ [
     # Remove references to non‐Nix search paths.
     ./remove-impure-search-paths.patch
@@ -132,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional qt5UI qtbase
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     iconv
-    iconv.dev
+    (lib.getDev iconv)
   ];
 
   strictDeps = true;
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 0ebc44219dd3..b463d1dfb043 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -554,6 +554,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
         cmake = self.cmakeMinimal;
 
+        cmakeMinimal = super.cmakeMinimal.override {
+          patchDarwinToolPaths = false;
+          iconv = super.libiconvReal;
+        };
+
         # Use libiconvReal with gettext to break an infinite recursion.
         gettext = super.gettext.override { libiconv = super.libiconvReal; };
 
