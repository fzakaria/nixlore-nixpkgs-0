From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] [WIP] jetbrains.source
Date: Thu, 02 Apr 2026 22:28:24 +0000
Message-ID: <506152.patch.2c300a5c4a7c@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/2c300a5c4a7c3f5456c129104646ceb71aa9faf0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/build-scripts-module-bazel.patch  | 16 ++----
 .../patches/jps-to-bazel-env-bash.patch       |  2 +-
 ...psModelToBazelCommunityOnly-env-bash.patch |  2 +-
 .../jetbrains/patches/module-bazel.patch      | 49 +++++++++++--------
 .../patches/rules_java_toolchains.patch       |  9 ++++
 .../patches/toolchains_llvm_os_release.patch  | 10 ----
 .../editors/jetbrains/source/build.nix        | 39 +++++++--------
 .../ba/bazel_8/build-support/bazelPackage.nix | 13 +----
 8 files changed, 62 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch

diff --git a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
index 58f653c31d61..fd5dcf8a2498 100644
--- a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
+++ b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
@@ -1,8 +1,8 @@
 --- a/platform/build-scripts/bazel/MODULE.bazel
 +++ b/platform/build-scripts/bazel/MODULE.bazel
-@@ -5,12 +5,20 @@
+@@ -4,6 +4,14 @@
+ )
  
- bazel_dep(name = "bazel_skylib", version = "1.9.0")
  bazel_dep(name = "rules_java", version = "9.3.0")
 +single_version_override(
 +    module_name = "rules_java",
@@ -12,19 +12,11 @@
 +        "//build:rules_java_stub.patch",
 +    ],
 +)
-+
  bazel_dep(name = "rules_kotlin", version = "2.2.2")
  archive_override(
      module_name = "rules_kotlin",
--    sha256 = "45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0",
-     strip_prefix = "rules_kotlin-@rulesKotlinRev@",
--    url = "https://github.com/JetBrains/rules_kotlin/archive/@rulesKotlinRev@.zip",
-+    url = "file://@rulesKotlin@",
- )
- 
- bazel_dep(name = "rules_jvm_external", version = "6.10")
-@@ -97,6 +105,14 @@
- )
+@@ -72,6 +80,14 @@
+ use_repo(maven, "j2b_maven")
  
  bazel_dep(name = "rules_python", version = "1.7.0")
 +single_version_override(
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
index 3f3480e3f6e8..5401fb02891d 100644
--- a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
@@ -5,7 +5,7 @@
  
  cd "$script_dir"
 -exec /bin/bash "$root/bazel.cmd" run //:jps-to-bazel -- "$@"
-+echo "TODO REMOVE ME FROM PATCH: patch jps-to-bazel.cmd"; exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache //:jps-to-bazel -- "$@"
++exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=$root/repo_cache //:jps-to-bazel -- "$@"
  :CMDSCRIPT
  
  pushd "%~dp0"
diff --git a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
index 798c010108fe..40ac6d8dc227 100644
--- a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
@@ -5,7 +5,7 @@
  script_dir="$(cd "$(dirname "$0")"; pwd)"
  cd "$script_dir/../platform/build-scripts/bazel"
 -exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
-+echo "TODO REMOVE ME FROM PATCH: patch jpsModelToBazelCommunityOnly.cmd"; exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache  "$@" //:jps-to-bazel
++exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=../../../repo_cache  "$@" //:jps-to-bazel
  
  :CMDSCRIPT
  
diff --git a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
index 4dc1a41d5ee7..55dc780a16be 100644
--- a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
+++ b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
@@ -1,13 +1,7 @@
 --- a/MODULE.bazel
 +++ b/MODULE.bazel
-@@ -6,11 +6,19 @@
- bazel_dep(name = "rules_kotlin", version = "2.2.2")
- archive_override(
-     module_name = "rules_kotlin",
--    sha256 = "45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0",
-     strip_prefix = "rules_kotlin-@rulesKotlinRev@",
--    url = "https://github.com/JetBrains/rules_kotlin/archive/@rulesKotlinRev@.zip",
-+    url = "file://@rulesKotlin@",
+@@ -11,6 +11,15 @@
+     url = "https://github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip",
  )
  bazel_dep(name = "rules_java", version = "9.3.0")
 +single_version_override(
@@ -22,20 +16,33 @@
  bazel_dep(name = "rules_jvm", version = "0.0.1")
  bazel_dep(name = "protobuf", version = "33.4")
  single_version_override(
-@@ -64,7 +72,10 @@
- single_version_override(
-     module_name = "toolchains_llvm",
-     patch_strip = 1,
--    patches = ["//build:toolchains_llvm-windows_support.patch"],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
-+    patches = [
-+        "//build:toolchains_llvm-windows_support.patch",  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
-+        "//build:toolchains_llvm_os_release.patch"
-+    ],
- )
+@@ -60,29 +69,18 @@
+ 
+ http_file = use_repo_rule("@bazel_tools//tools/build_defs/repo:http.bzl", "http_file")
  
- llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
-@@ -83,6 +94,14 @@
- )  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+-bazel_dep(name = "toolchains_llvm", version = "1.6.0")
+-single_version_override(
+-    module_name = "toolchains_llvm",
+-    patch_strip = 1,
+-    patches = ["//build:toolchains_llvm-windows_support.patch"],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
+-)
+-
+-llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+-llvm.toolchain(
+-    name = "llvm_toolchain",
+-    llvm_version = "20.1.3",
+-)
+-
+-# No sysroot is wired as this MODULE.bazel is public
+-
+-use_repo(llvm, "llvm_toolchain", "llvm_toolchain_llvm")
+-
+-register_toolchains(
+-    "@llvm_toolchain//:all",
+-    dev_dependency = True,
+-)  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
++bazel_dep(name = "llvm", version = "0.7.0")
++register_toolchains("@llvm//toolchain:all")
  
  bazel_dep(name = "rules_python", version = "1.7.0")
 +single_version_override(
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
index 9f28c75bdb47..344c579d29f3 100644
--- a/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
+++ b/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
@@ -119,3 +119,12 @@
  )
  
  string_setting(
+@@ -387,7 +295,7 @@
+ 
+ default_java_toolchain(
+     name = "prebuilt_toolchain",
+-    configuration = PREBUILT_TOOLCHAIN_CONFIGURATION,
++    configuration = DEFAULT_TOOLCHAIN_CONFIGURATION,
+     toolchain_definition = False,
+ )
+ 
diff --git a/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch b/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch
deleted file mode 100644
index fadb0ab18128..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/toolchain/internal/common.bzl
-+++ b/toolchain/internal/common.bzl
-@@ -89,6 +89,7 @@
- ]
- 
- def _linux_dist(rctx):
-+    return "nixos", "build"
-     info = {}
-     for line in rctx.read("/etc/os-release").splitlines():
-         parts = line.split("=", 1)
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index cc509e66ca70..cc67f9e3885f 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -56,12 +56,6 @@ let
     hash = "sha256-cAEpCekXY4kT/Y4Un79yyRI3VQUj3NhfF5YCXG1T6qM=";
   };
 
-  rulesKotlinRev = "30e89b8f9a246952e14eb6f56c2265a46bf4dc54";
-  rulesKotlin = fetchurl {
-    url = "https://github.com/JetBrains/rules_kotlin/archive/${rulesKotlinRev}.zip";
-    hash = "sha256-Raj3P9Zj3wLf0pJc974CoDsHXdFPi0c91FT+6qKOVNA=";
-  };
-
   localJdkVersion = "local_jdk_21";
   bazelArgs = [
     #"--verbose_failures"
@@ -129,9 +123,6 @@ let
     # Patch precompiled Python toolchain
     cp ${pythonPatchelfPatch} $out/build/rules_python_patch_host_python.patch
     cp ${pythonPatchelfPatch} $out/platform/build-scripts/bazel/build/rules_python_patch_host_python.patch
-    # Patch for OS detection in llvm_toolchains
-    cp ${../patches/toolchains_llvm_os_release.patch} $out/build/toolchains_llvm_os_release.patch
-    cp ${../patches/toolchains_llvm_os_release.patch} $out/platform/build-scripts/bazel/build/toolchains_llvm_os_release.patch
     # patches are added to MODULE.bazel files in the patches section. - BUILD.bazel file needed to be appliable
     touch $out/platform/build-scripts/bazel/build/BUILD.bazel
   '';
@@ -250,6 +241,19 @@ let
     else
       "//build:i_build_target";
 
+  # TODO: pass in
+  bazelRepoCacheFODHashes =
+    if buildType == "pycharm" then
+      {
+        aarch64-linux = ""; # TODO
+        x86_64-linux = ""; # TODO
+      }
+    else
+      {
+        aarch64-linux = ""; # TODO
+        x86_64-linux = "sha256-ZPUd0xFC3Jlkmien9vBdw5tCHgfwvd6q/fulXOrl+2s=";
+      };
+
   xplat-launcher = fetchzip {
     urls = [
       "https://cache-redirector.jetbrains.com/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
@@ -260,12 +264,8 @@ let
   };
 
   patches = [
-    (replaceVars ../patches/module-bazel.patch {
-      inherit rulesKotlin rulesKotlinRev;
-    })
-    (replaceVars ../patches/build-scripts-module-bazel.patch {
-      inherit rulesKotlin rulesKotlinRev;
-    })
+    ../patches/module-bazel.patch
+    ../patches/build-scripts-module-bazel.patch
     (replaceVars ../patches/jps-dynamic-deps-env-bash.patch {
       bashPath = lib.getExe bash;
     })
@@ -322,13 +322,13 @@ bazel.package {
     strace
     # TODO: Remove
     vim
+    autoPatchelfHook
   ];
 
   bazel = bazel;
   targets = [ bazelTarget ];
   registry = bazelRegistry;
   commandArgs = bazelArgs;
-  fetchAll = true;
 
   #patches = [
   #../patches/no-download.patch
@@ -390,12 +390,7 @@ bazel.package {
   '';
 
   bazelRepoCacheFOD = {
-    outputHash =
-      {
-        aarch64-linux = ""; # TODO
-        x86_64-linux = "sha256-MNe6Xj5lzbuL0nYzq+6XJCkQWAUfNNgIthRgRTkEe1g=";
-      }
-      .${stdenv.hostPlatform.system};
+    outputHash = bazelRepoCacheFODHashes.${stdenv.hostPlatform.system};
     outputHashAlgo = "sha256";
   };
 
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index 2fe5981459e7..c6d7e5ec2252 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -19,8 +19,6 @@
   patches ? [ ],
   serverJavabase ? null,
   registry ? null,
-  # fetch all targets to repo cache when using bazelRepoCacheFOD
-  fetchAll ? false,
   bazelRepoCacheFOD ? {
     outputHash = null;
     outputHashAlgo = "sha256";
@@ -61,18 +59,11 @@ let
         inherit registry;
         inherit
           bazel
+          targets
           startupArgs
           serverJavabase
           ;
         command = "fetch";
-        targets =
-          if fetchAll then
-            [
-              "--all"
-              "--force"
-            ]
-          else
-            targets;
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
         bazelPreBuild = bazelPreBuild + ''
@@ -175,10 +166,10 @@ let
       targets
       startupArgs
       serverJavabase
+      commandArgs
       ;
     inherit installPhase;
     command = "build";
-    commandArgs = commandArgs ++ [ "--nofetch" ];
 
     passthru = passthru // {
       inherit bazelRepoCache bazelVendorDeps;
