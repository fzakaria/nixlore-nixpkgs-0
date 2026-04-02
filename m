From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] [WIP] jetbrains.source: get python deps to build; fetchRepoCache passes
Date: Thu, 02 Apr 2026 22:28:23 +0000
Message-ID: <506152.patch.9412ddc068ea@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/9412ddc068ea1b44cd0207838555fd5f33a008e0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/build-scripts-module-bazel.patch  | 15 ++++++++++++++
 .../patches/jps-to-bazel-env-bash.patch       |  2 +-
 ...psModelToBazelCommunityOnly-env-bash.patch |  3 ++-
 .../jetbrains/patches/module-bazel.patch      | 15 ++++++++++++++
 .../rules_python_patch_host_python.patch      | 20 +++++++++++++++++++
 .../editors/jetbrains/source/build.nix        | 17 +++++++++++++++-
 .../ba/bazel_8/build-support/bazelPackage.nix |  9 ++++++++-
 7 files changed, 77 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch

diff --git a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
index 44a4c8bef108..58f653c31d61 100644
--- a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
+++ b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
@@ -23,3 +23,18 @@
  )
  
  bazel_dep(name = "rules_jvm_external", version = "6.10")
+@@ -97,6 +105,14 @@
+ )
+ 
+ bazel_dep(name = "rules_python", version = "1.7.0")
++single_version_override(
++    module_name = "rules_python",
++    version = "1.7.0",
++    patch_strip = 1,
++    patches = [
++        "//build:rules_python_patch_host_python.patch",
++    ],
++)
+ 
+ # Use custom remote_java_tools_windows with vc_redist .dll files due to https://github.com/bazelbuild/rules_java/issues/316
+ http_archive = use_repo_rule("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
index 4296304be1ff..3f3480e3f6e8 100644
--- a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
@@ -5,7 +5,7 @@
  
  cd "$script_dir"
 -exec /bin/bash "$root/bazel.cmd" run //:jps-to-bazel -- "$@"
-+exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache //:jps-to-bazel -- "$@"
++echo "TODO REMOVE ME FROM PATCH: patch jps-to-bazel.cmd"; exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache //:jps-to-bazel -- "$@"
  :CMDSCRIPT
  
  pushd "%~dp0"
diff --git a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
index 71daf4cf010e..798c010108fe 100644
--- a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
@@ -5,7 +5,8 @@
  script_dir="$(cd "$(dirname "$0")"; pwd)"
  cd "$script_dir/../platform/build-scripts/bazel"
 -exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
-+exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache  "$@" //:jps-to-bazel
++echo "TODO REMOVE ME FROM PATCH: patch jpsModelToBazelCommunityOnly.cmd"; exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache  "$@" //:jps-to-bazel
  
  :CMDSCRIPT
  
+
diff --git a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
index def6d5c2d2f0..4dc1a41d5ee7 100644
--- a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
+++ b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
@@ -34,3 +34,18 @@
  )
  
  llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+@@ -83,6 +94,14 @@
+ )  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+ 
+ bazel_dep(name = "rules_python", version = "1.7.0")
++single_version_override(
++    module_name = "rules_python",
++    version = "1.7.0",
++    patch_strip = 1,
++    patches = [
++        "//build:rules_python_patch_host_python.patch",
++    ],
++)
+ 
+ kotlin_test_deps = use_repo_rule("//plugins/kotlin:kotlin_test_dependencies.bzl", "kotlin_test_deps")
+ kotlin_test_deps(name = "kotlin_test_deps")
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch b/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch
new file mode 100644
index 000000000000..57c425cbe04c
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch
@@ -0,0 +1,20 @@
+# Run patchelf on the used Python libraries
+--- a/python/private/toolchains_repo.bzl
++++ b/python/private/toolchains_repo.bzl
+@@ -363,6 +363,16 @@
+     )
+     python_tester = rctx.path("python_tester.py")
+     rctx.file(python_tester, python_tester_contents)
++    repo_utils.execute_checked(
++        rctx,
++        op = "NixPatchelf",
++        arguments = [
++            "@patchelf@",
++            "--set-interpreter",
++            "@dynamicLinker@",
++            rctx.path(python_binary)
++        ],
++    )
+     repo_utils.execute_checked(
+         rctx,
+         op = "CheckHostInterpreter",
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 0b676fb97a29..cc509e66ca70 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -13,10 +13,13 @@
   replaceVars,
   gcc,
   which,
+  patchelf,
   # TODO REMOVE
   breakpointHook,
   # TODO REMOVE
   strace,
+  # TODO REMOVE
+  vim,
 
   ant,
   cmake,
@@ -90,6 +93,13 @@ let
     }
   );
 
+  pythonPatchelfPatch = (
+    replaceVars ../patches/rules_python_patch_host_python.patch {
+      patchelf = lib.getExe patchelf;
+      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
+    }
+  );
+
   src = runCommand "intellij-community-source" { } ''
     cp -r ${ideaSrc} $out
     chmod +w -R $out
@@ -116,6 +126,9 @@ let
     # Fix /usr/bin/env usage in the Java stub
     cp ${javaStubPatch} $out/build/rules_java_stub.patch
     cp ${javaStubPatch} $out/platform/build-scripts/bazel/build/rules_java_stub.patch
+    # Patch precompiled Python toolchain
+    cp ${pythonPatchelfPatch} $out/build/rules_python_patch_host_python.patch
+    cp ${pythonPatchelfPatch} $out/platform/build-scripts/bazel/build/rules_python_patch_host_python.patch
     # Patch for OS detection in llvm_toolchains
     cp ${../patches/toolchains_llvm_os_release.patch} $out/build/toolchains_llvm_os_release.patch
     cp ${../patches/toolchains_llvm_os_release.patch} $out/platform/build-scripts/bazel/build/toolchains_llvm_os_release.patch
@@ -307,6 +320,8 @@ bazel.package {
     breakpointHook
     # TODO: Remove
     strace
+    # TODO: Remove
+    vim
   ];
 
   bazel = bazel;
@@ -378,7 +393,7 @@ bazel.package {
     outputHash =
       {
         aarch64-linux = ""; # TODO
-        x86_64-linux = "";
+        x86_64-linux = "sha256-MNe6Xj5lzbuL0nYzq+6XJCkQWAUfNNgIthRgRTkEe1g=";
       }
       .${stdenv.hostPlatform.system};
     outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index 4a1ca001782f..2fe5981459e7 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -65,7 +65,14 @@ let
           serverJavabase
           ;
         command = "fetch";
-        targets = if fetchAll then [ "--all" ] else targets;
+        targets =
+          if fetchAll then
+            [
+              "--all"
+              "--force"
+            ]
+          else
+            targets;
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
         bazelPreBuild = bazelPreBuild + ''
