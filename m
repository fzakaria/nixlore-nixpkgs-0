From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] bazel_8: changes to repoCache build
Date: Thu, 02 Apr 2026 22:28:25 +0000
Message-ID: <506152.patch.96de9955cc3d@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/96de9955cc3dca33a49c0476a7e0830936b4c606
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes by boltzmannrain rework the bazel_8 vendoring process for JetBrains IDEs to build.

Source commits: https://github.com/boltzmannrain/nixpkgs/compare/fbb4cb95f81097fa79dae76545e2e7f6dc311f93...ac54c22acff13a3bed0e1db95c2696b43989c22b
---
 .../ba/bazel_8/build-support/bazelPackage.nix | 166 +++++++++---------
 pkgs/by-name/ba/bazel_8/examples.nix          |  50 +++---
 2 files changed, 108 insertions(+), 108 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index c6d7e5ec2252..4c582f6d57d8 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -1,4 +1,6 @@
 {
+  bash,
+  coreutils,
   callPackage,
   gnugrep,
   lib,
@@ -16,23 +18,20 @@
   startupArgs ? [ ],
   commandArgs ? [ ],
   env ? { },
-  patches ? [ ],
   serverJavabase ? null,
   registry ? null,
   bazelRepoCacheFOD ? {
     outputHash = null;
     outputHashAlgo = "sha256";
   },
-  bazelVendorDepsFOD ? {
-    outputHash = null;
-    outputHashAlgo = "sha256";
-  },
-  bazelPreBuild ? "",
+  postUnpack ? null,
+  bazelPreBuild ? "", # TODO: find a better interface, currently whether it is before or mkdir isn't clear
+  patches ? [ ],
   installPhase,
   buildInputs ? [ ],
   nativeBuildInputs ? [ ],
   autoPatchelfIgnoreMissingDeps ? null,
-  passthru ? { },
+  autoPatchelfVendorDirs ? [ ],
 }:
 let
   # FOD produced by `bazel fetch`
@@ -42,17 +41,22 @@ let
   #        isn't stable too. Parsing it into nix fetch* commands isn't trivial but might be possible)
   bazelRepoCache =
     if bazelRepoCacheFOD.outputHash == null then
+      # TODO: make repo cache required now that vendor FOD is removed?
       null
     else
       (callPackage ./bazelDerivation.nix { } {
+        # TODO: get rid of following steps to avoid possible bazel content-addressing issues?
+        # - shrinking RPATHs of ELF executables and libraries
+        # - patching script interpreter paths
         name = "bazelRepoCache";
         inherit (bazelRepoCacheFOD) outputHash outputHashAlgo;
         inherit
           src
+          postUnpack
+          patches
           version
           sourceRoot
           env
-          patches
           buildInputs
           nativeBuildInputs
           ;
@@ -66,15 +70,15 @@ let
         command = "fetch";
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
-        bazelPreBuild = bazelPreBuild + ''
+        bazelPreBuild = ''
           mkdir repo_cache
-        '';
+        ''
+        + bazelPreBuild;
         installPhase = ''
           mkdir -p $out/repo_cache
           cp -r --reflink=auto repo_cache/* $out/repo_cache
         '';
       });
-  # Stage1: FOD produced by `bazel vendor`, Stage2: eventual patchelf or other tuning
   # Vendor deps contains unpacked&patches external dependencies, this may need Nix-specific
   # patching to address things like
   # - broken symlinks
@@ -82,98 +86,86 @@ let
   # - autoPatchelf for externally-fetched binaries
   #
   # Either repo cache or vendor deps should be enough to build a given package
-  bazelVendorDeps =
-    if bazelVendorDepsFOD.outputHash == null then
-      null
-    else
-      (
-        let
-          stage1 = callPackage ./bazelDerivation.nix { } {
-            name = "bazelVendorDepsStage1";
-            inherit (bazelVendorDepsFOD) outputHash outputHashAlgo;
-            inherit
-              src
-              version
-              sourceRoot
-              env
-              patches
-              buildInputs
-              nativeBuildInputs
-              ;
-            inherit registry;
-            inherit
-              bazel
-              targets
-              startupArgs
-              serverJavabase
-              ;
-            dontFixup = true;
-            command = "vendor";
-            outputHashMode = "recursive";
-            commandArgs = [ "--vendor_dir=vendor_dir" ] ++ commandArgs;
-            bazelPreBuild = bazelPreBuild + ''
-              mkdir vendor_dir
-            '';
-            bazelPostBuild = ''
-              # remove symlinks that point to locations under bazel_src/
-              find vendor_dir -type l -lname "$HOME/*" -exec rm '{}' \;
-              # remove symlinks to temp build directory on darwin
-              find vendor_dir -type l -lname "/private/var/tmp/*" -exec rm '{}' \;
-              # remove broken symlinks
-              find vendor_dir -xtype l -exec rm '{}' \;
-
-              # remove .marker files referencing NIX_STORE as those references aren't allowed in FOD
-              (${gnugrep}/bin/grep -rI "$NIX_STORE/" vendor_dir --files-with-matches --include="*.marker" --null || true) \
-                | xargs -0 --no-run-if-empty rm
-            '';
-            installPhase = ''
-              mkdir -p $out/vendor_dir
-              cp -r --reflink=auto vendor_dir/* $out/vendor_dir
-            '';
-
-          };
-        in
-        stdenv.mkDerivation {
-          name = "bazelVendorDeps";
-          buildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook ++ buildInputs;
-          inherit autoPatchelfIgnoreMissingDeps;
-          src = stage1;
-          installPhase = ''
-            cp -r . $out
-          '';
-        }
-      );
-
+  # TODO: make vendoring stage opt-in if no patching is needed
+  # TODO: also consider simple text patching ability via registry rewrites
+  #
+  # TODO: maybe vendorDeps should be fused with the main build? It's not a FOD anymore so why not
+  #       consider patching a patch phase during package build step? Would save disk space - repoCache
+  #       can be often compressed, vendorDeps are uncompressed and cover same content, modulo applied patches.
+  #       As opt-in it might be useful to grab patched vendor deps to debug outside nix build?
   package = callPackage ./bazelDerivation.nix { } {
     inherit
       name
       src
+      postUnpack
+      patches
       version
       sourceRoot
       env
-      patches
-      buildInputs
       nativeBuildInputs
       ;
-    inherit
-      registry
-      bazelRepoCache
-      bazelVendorDeps
-      bazelPreBuild
-      ;
+    buildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook ++ buildInputs;
+    inherit autoPatchelfIgnoreMissingDeps;
+    # autoPatchelf will cross-link different jdks if run on top-level, we'll run manually
+    dontAutoPatchelf = true;
+    bazelPreBuild = ''
+      mkdir vendor_dir
+      ${bazelPreBuild}
+      ${bazel}/bin/bazel ${
+        lib.escapeShellArgs (
+          lib.optional (serverJavabase != null) "--server_javabase=${serverJavabase}"
+          ++ [ "--batch" ]
+          ++ startupArgs
+        )
+      } vendor ${
+        lib.escapeShellArgs (
+          [ "--vendor_dir=vendor_dir" ]
+          ++ lib.optional (registry != null) "--registry=file://${registry}"
+          ++ lib.optional (bazelRepoCache != null) "--repository_cache=repo_cache"
+          ++ commandArgs
+          ++ targets
+        )
+      }
+
+                    function sedVerbose() {
+                      local path=$1; shift;
+                      sed -i".bak-nix" "$path" "$@"
+                      diff -U0 "$path.bak-nix" "$path" | sed "s/^/  /" || true
+                      rm -f "$path.bak-nix"
+                    }
+                    # TODO: make opt-in & customizable
+                    ${gnugrep}/bin/grep -rlZ --include="*.bzl" --include "BUILD.bazel" --include "BUILD" /bin/bash vendor_dir \
+                      | while IFS="" read -r -d "" path; do
+                          echo "$path"
+                          sedVerbose "$path" \
+                            -e 's!/usr/bin/bash!${bash}/bin/bash!g' \
+                            -e 's!/bin/bash!${bash}/bin/bash!g'
+                      done;
+                    # TODO: make opt-in & customizable
+                    ${gnugrep}/bin/grep -rlZ --include="*.bzl" --include "BUILD.bazel" --include "BUILD" --include "java_stub_template.txt" /usr/bin/env vendor_dir \
+                      | while IFS="" read -r -d "" path; do
+                          echo "$path"
+                          sedVerbose "$path" \
+                            -e 's!/usr/bin/env bash!${bash}/bin/bash!g' \
+                            -e 's!/usr/bin/env!${coreutils}/bin/env!g'
+                      done;
+
+      # autoPatchelf may fail on some paths without permissions change
+      chmod -R u+w vendor_dir
+      ${builtins.concatStringsSep "\n" (
+        map (d: "autoPatchelf \"vendor_dir/${d}\"") autoPatchelfVendorDirs
+      )}
+    '';
+    inherit registry bazelRepoCache;
     inherit
       bazel
       targets
       startupArgs
       serverJavabase
-      commandArgs
       ;
+    commandArgs = commandArgs ++ [ "--vendor_dir=vendor_dir" ];
     inherit installPhase;
     command = "build";
-
-    passthru = passthru // {
-      inherit bazelRepoCache bazelVendorDeps;
-    };
   };
 in
-package
+package // { passthru = { inherit bazelRepoCache; }; }
diff --git a/pkgs/by-name/ba/bazel_8/examples.nix b/pkgs/by-name/ba/bazel_8/examples.nix
index 689bb9c0a753..891b26d8924e 100644
--- a/pkgs/by-name/ba/bazel_8/examples.nix
+++ b/pkgs/by-name/ba/bazel_8/examples.nix
@@ -8,20 +8,25 @@
   jdk_headless,
   callPackage,
   zlib,
+  libxi,
+  libxtst,
+  alsa-lib,
+  libxrender,
+  libxcrypt-legacy,
 }:
 let
   bazelPackage = callPackage ./build-support/bazelPackage.nix { };
   registry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
-    rev = "722299976c97e5191045c8016b7c8532189fc3f6";
-    sha256 = "sha256-hi5BKI94am2LCXD93GBeT0gsODxGeSsd0OrhTwpNAgM=";
+    rev = "5b592bb7e0cf107a2680a417db97db52bcd1afa3";
+    sha256 = "sha256-Qn4KKZr5qY16XZWMaDc3YUywzj4YXE0qh2oleGtsP44=";
   };
   src = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "examples";
-    rev = "9d6a2e67d29b8b6208d22d70cb22880345bb6803";
-    sha256 = "sha256-NQqXsmX7hyTqLINkz1rnavx15jQTdIKpotw42rGc5mc=";
+    rev = "daadf13928d9e091ff0c26ce53aea3099a8fc6a3";
+    sha256 = "sha256-ekX3TWwAbE/oFpfejLKyiJS1JfgYNZAn9n2k0V2W12Q=";
   };
 in
 {
@@ -29,11 +34,23 @@ in
     inherit src registry;
     sourceRoot = "source/java-tutorial";
     name = "java-tutorial";
-    targets = [ "//:ProjectRunner" ];
+    targets = [
+      "//:ProjectRunner"
+      "@@rules_java+//toolchains:platformclasspath"
+    ];
+    autoPatchelfVendorDirs = [
+      "rules_java++toolchains+remotejdk11_linux"
+      "rules_java++toolchains+remotejdk21_linux"
+    ];
     bazel = bazel_8;
-    commandArgs = [
-      "--extra_toolchains=@@rules_java++toolchains+local_jdk//:all"
-      "--tool_java_runtime_version=local_jdk_21"
+    buildInputs = [
+      zlib
+      stdenv.cc.cc
+      libxi
+      libxtst
+      alsa-lib
+      libxrender
+      libxcrypt-legacy
     ];
     env = {
       JAVA_HOME = jdk_headless.home;
@@ -47,10 +64,7 @@ in
     bazelRepoCacheFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-FwHsg9P65Eu/n8PV7UW90bvBNG+U67zizRy6Krk32Yg=";
-          aarch64-linux = "sha256-W8h2tCIauGnEvPpXje19bZUE/izHaCQ0Wj4nMaP3nkc=";
-          x86_64-darwin = "sha256-XIrGRmYDDRN3Kkt1dFWex1bPRMeIHAR+XWLqB/PpOAM=";
-          x86_64-linux = "sha256-VBckTQAK5qeyi2ublk+Dcga5O5XZg3bfHR6Yaw6vSp0=";
+          x86_64-linux = "sha256-R7wuLuV9KYWo2tTmVtYtuW0Hr5Q4b+WbSFbNG7iW9hc=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
@@ -77,10 +91,7 @@ in
     bazelRepoCacheFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          aarch64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          x86_64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          x86_64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
+          x86_64-linux = "sha256-jFZX2FYuhj9OAOkH2jLXAdDHBP/baxeqZzg6dPH+vGI=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
@@ -105,13 +116,10 @@ in
     ];
     nativeBuildInputs = lib.optional (stdenv.hostPlatform.isDarwin) cctools;
     autoPatchelfIgnoreMissingDeps = [ "librustc_driver-*.so" ];
-    bazelVendorDepsFOD = {
+    bazelRepoCacheFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-wjVwHQEtIoApY01s9AEVExmRhy+LLQv0/B2vAxmXz+o=";
-          aarch64-linux = "sha256-Z7Y8bBEaPgp9y6RZoC5Ewqvzi//vnamkpeHXGpoBFAQ=";
-          x86_64-darwin = "sha256-aUTfOrsa59zUE0Wb+u5TORQR0nAGQ/7MWSRHc2hcXoo=";
-          x86_64-linux = "sha256-yrXIJocCGq4NYW0jg5s2cMDEvknrtjtBQo6cZFbz8CE=";
+          x86_64-linux = "sha256-dcDCZYMByMBdAXhvgu8EkP4f1bqMvSiMsA+0F3ShIaw=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
