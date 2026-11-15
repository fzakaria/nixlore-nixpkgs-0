From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: keep Nix store references out of the deps archive
Date: Sun, 15 Nov 2026 20:43:29 +0000
Message-ID: <588740.patch.73484c3cc296@nixpkgs.nixlore.dev>
In-Reply-To: <588740@nixpkgs.nixlore.dev>
References: <588740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588740/commits/73484c3cc296b6c602e15254a47cc421a475be90
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deps fixed-output hash changed whenever nixpkgs bumped glibc, bash
or patchelf, so builders that did not already have the old store path
failed with a hash mismatch (ofborg only "passed" because it reused an
existing path). The archive normalized store path hashes to aaaa…, but
kept the `name-version` suffix, and two files carried such references:

- The hermetic python_3_11 binary, which our rules_python patch
  patchelfs during the fetch so Bazel can run it. It embedded
  `…-glibc-<version>/lib/ld-linux-x86-64.so.2`, and its ELF layout also
  depends on the patchelf version (0.15.2 and 0.19.2 produce different
  files).
- rules_shell's `local_config_shell/BUILD`, which records the
  `bash-interactive-<version>` path. We already dropped the older
  `local_config_sh` repository but not this one.

The rules_python patch now keeps a pristine `*.nix-unpatched` copy of
the interpreter, and installPhase restores it before archiving; the
build phase already re-patchelfs python_3_* repositories.
`local_config_shell` is removed like the other local_config_*
repositories, and Bazel regenerates it in the build phase.

Since hash normalization only hid the problem, drop it and make the
installPhase check reject any /nix/store reference in file contents or
symlink targets, printing the offending files. Future leaks now fail
the deps build loudly instead of silently tying the fixed-output hash
to the nixpkgs revision.

With this change the CPU deps archive is identical across nixpkgs
revisions with different patchelf, glibc and bash versions (current
master and 87904c94 both produce the same hash).

The CUDA archive contains no store references either, but its content
changes too, so its hash is refreshed. The pinned manifest key (CUDA
12.9.1 / cuDNN 9.22.0) no longer matched any cudaPackages set, so key
the hash on cudaPackages_12_9 (CUDA 12.9.2 / cuDNN 9.27.0) instead. The
archive turns out to be identical for both manifest pairs, since the
CUDA repositories are stripped and regenerated in the build phase. The
default cudaPackages (13.5) cannot be supported by this XLA revision:
its pinned rules_ml_toolchain only knows CUDA releases up to 13.1.

Fix two evaluation bugs on the way:

- `attrs.${name} or throw "msg"` parses as `(attrs.${name} or throw)
  "msg"`, so a matching CUDA manifest failed with "attempt to call
  something which is not a function but a string".
- `meta.problems.unsupported-cuda-toolkit` only consulted the pinned
  cudaHashes table, so CUDA builds for other manifests stayed broken
  even with the caller-supplied deps outputHash override that
  tests/README.md documents. Raise it only for CUDA builds whose final
  deps outputHash fails to evaluate.

tests/eval.nix and the tests/README.md commands used the default
cudaPackages, which is newer than the XLA pin supports, and eval.nix
pinned the old CUDA/cuDNN versions; point both at cudaPackages_12_9.

Resolves #583842
---
 pkgs/by-name/xl/xla/package.nix               | 74 ++++++++++---------
 .../xl/xla/rules-python-nix-patchelf.patch    |  8 +-
 pkgs/by-name/xl/xla/tests/README.md           | 35 +++++----
 pkgs/by-name/xl/xla/tests/eval.nix            | 38 ++++++----
 4 files changed, 93 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index be6613dc87a7..9b7b7b8fa411 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -45,12 +45,12 @@ let
   cudaManifestHash = builtins.hashString "sha256" (builtins.toJSON cudaManifests);
   cudaLocal = callPackage ./cuda-local.nix { inherit cudaPackages; };
   cudaHashes = {
-    "41d8c351dd9ceb95086c8fc2ebcb49b317c5082393220e5919372a7860487c60" =
-      "sha256-BXPlzvYSCOudbKgHU/IhHaHG5umNBGgD0hKl7jnOxcc=";
+    "d0cec4ea055822b5d09b10ea410abf90852c910273de16e2f23cb884e2d5ce99" =
+      "sha256-6WS3Zo9N2IdTwtqePqKwwMIOZ4ZLZnK/KZzCFJQ+tXg=";
   };
   cudaHash =
-    cudaHashes.${cudaManifestHash} or throw
-      "xla: no Bazel dependency hash for these CUDA/cuDNN manifests; overrideAttrs with deps.overrideAttrs { outputHash = ...; outputHashAlgo = \"sha256\"; } (see tests/README.md)";
+    cudaHashes.${cudaManifestHash}
+      or (throw "xla: no Bazel dependency hash for these CUDA/cuDNN manifests; overrideAttrs with deps.overrideAttrs { outputHash = ...; outputHashAlgo = \"sha256\"; } (see tests/README.md)");
 
   # Keep a real build-only driver, not a toolkit stub, for CUDA-linked exec
   # tools. CCCL has its own LOCAL_CCCL_PATH hook and stays pinned by XLA.
@@ -192,8 +192,9 @@ in
     # rules_python's python_repository.bzl to run patchelf right after
     # extracting the binary, using NIX_DYNAMIC_LINKER from --repo_env.
     #
-    # In the build phase, fetchAttrs.installPhase normalizes all /nix/store
-    # paths for reproducibility (breaking the patchelf), so
+    # The patched binary embeds the glibc store path, and its ELF layout depends
+    # on the patchelf version, so the patch keeps a pristine *.nix-unpatched
+    # copy that fetchAttrs.installPhase restores before archiving.
     # buildAttrs.postConfigure re-patchelfs the binary for the actual build.
     + ''
       cp ${./rules-python-nix-patchelf.patch} third_party/py/rules_python_nix_patchelf.patch
@@ -291,7 +292,7 @@ in
 
     sha256 =
       {
-        cpu.x86_64-linux = "sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=";
+        cpu.x86_64-linux = "sha256-20LrJ1amS20l1lyWSJlE/y24Gwifha6lmjTwax3DNkA=";
         # This hash covers the selected manifests, not cudaCapabilities. Alternate
         # manifests need a caller-supplied deps outputHash/outputHashAlgo override.
         cuda.x86_64-linux = cudaHash;
@@ -302,18 +303,25 @@ in
     # buildBazelPackage normally removes every top-level symlink. Preserve
     # directory aliases used by hermetic LLVM, sysroot, and CUDA repositories.
     # Repository archives can contain read-only directories and symlinks.
-    # Normalize the fully materialized archive tree only after repository
-    # aliases have been copied into it.
+    # Check the fully materialized archive tree only after repository aliases
+    # have been copied into it. Any /nix/store reference, even with its hash
+    # normalized, ties the fixed-output hash to the nixpkgs revision through the
+    # referenced package's name and version, so reject them all.
     installPhase = ''
       runHook preInstall
 
       ${lib.optionalString cudaSupport removeLocalCudaRepositories}chmod -R +w "$bazelOut/external"
 
+      find "$bazelOut/external" -name '*.nix-unpatched' -type f | while read -r pristine; do
+        mv "$pristine" "''${pristine%.nix-unpatched}"
+      done
+
       rm -rf $bazelOut/external/{bazel_tools,\@bazel_tools.marker}
       rm -rf $bazelOut/external/{embedded_jdk,\@embedded_jdk.marker}
       rm -rf $bazelOut/external/{local_config_cc,\@local_config_cc.marker}
       rm -rf $bazelOut/external/{local_config_python,\@local_config_python.marker}
       rm -rf $bazelOut/external/{local_config_sh,\@local_config_sh.marker}
+      rm -rf $bazelOut/external/{local_config_shell,\@local_config_shell.marker}
       rm -rf $bazelOut/external/{local_config_xcode,\@local_config_xcode.marker}
       rm -rf $bazelOut/external/{local_execution_config_python,\@local_execution_config_python.marker}
       rm -rf $bazelOut/external/{local_jdk,\@local_jdk.marker}
@@ -342,26 +350,18 @@ in
       done
 
       chmod -R +w "$bazelOut/external"
-      find "$bazelOut/external" -type f -exec \
-        sed -i 's|/nix/store/[a-z0-9]\{32\}-|/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-|g' {} +
       find "$bazelOut/external" -name '*.pyc' -delete
 
-      remaining_store_refs="$(
+      store_refs="$(
         {
-          find "$bazelOut/external" -type f -exec \
-            grep -aohE '/nix/store/[a-z0-9]{32}-' {} + \
-            || true
-          find "$bazelOut/external" -type l -exec readlink {} \; \
-            | grep -oE '/nix/store/[a-z0-9]{32}-' \
-            || true
+          grep -raoE '/nix/store/[a-z0-9]{32}-[a-zA-Z0-9+._?=-]*' "$bazelOut/external" || true
+          find "$bazelOut/external" -type l -lname '/nix/store/*' -printf '%p -> %l\n'
         } \
-          | grep -vFx '/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-' \
-          | sort -u \
-          || true
+          | sort -u
       )"
-      if [ -n "$remaining_store_refs" ]; then
-        printf '%s\n' "$remaining_store_refs" >&2
-        echo "un-normalized Nix store reference in Bazel dependency archive" >&2
+      if [ -n "$store_refs" ]; then
+        printf '%s\n' "$store_refs" >&2
+        echo "Nix store reference in Bazel dependency archive" >&2
         exit 1
       fi
 
@@ -596,16 +596,6 @@ in
     ++ lib.optionals cudaSupport ([ lib.licenses.nvidiaCudaRedist ] ++ cudaPackages.cudnn.meta.license);
     maintainers = with lib.maintainers; [ samuela ];
     platforms = [ "x86_64-linux" ];
-    problems = lib.optionalAttrs (cudaSupport && !(lib.hasAttr cudaManifestHash cudaHashes)) {
-      unsupported-cuda-toolkit = {
-        message = ''
-          Unsupported cuda version for XLA.
-            Current `cudaManifestHash`: ${cudaManifestHash}
-            Supported hash(es): ${lib.concatStringsSep ", " (builtins.attrNames cudaHashes)}
-        '';
-        kind = "broken";
-      };
-    };
   };
 }).overrideAttrs
   # buildBazelPackage accepts only an attrset, not mkDerivation's finalAttrs callback.
@@ -623,5 +613,21 @@ in
         inherit cudaSupport;
         inherit (checks) tests testers;
       };
+      # Check the final deps so that a caller-supplied outputHash for other
+      # CUDA/cuDNN manifests (see tests/README.md) also clears the problem.
+      meta = previousAttrs.meta // {
+        problems =
+          lib.optionalAttrs (cudaSupport && !(builtins.tryEval finalAttrs.deps.outputHash).success)
+            {
+              unsupported-cuda-toolkit = {
+                message = ''
+                  Unsupported cuda version for XLA.
+                    Current `cudaManifestHash`: ${cudaManifestHash}
+                    Supported hash(es): ${lib.concatStringsSep ", " (builtins.attrNames cudaHashes)}
+                '';
+                kind = "broken";
+              };
+            };
+      };
     }
   )
diff --git a/pkgs/by-name/xl/xla/rules-python-nix-patchelf.patch b/pkgs/by-name/xl/xla/rules-python-nix-patchelf.patch
index cb54445851b6..36eb23d39d0a 100644
--- a/pkgs/by-name/xl/xla/rules-python-nix-patchelf.patch
+++ b/pkgs/by-name/xl/xla/rules-python-nix-patchelf.patch
@@ -7,7 +7,7 @@ and applied after rules_python is fetched.
 
 --- a/python/private/python_repository.bzl
 +++ b/python/private/python_repository.bzl
-@@ -96,6 +96,20 @@
+@@ -96,6 +96,26 @@
      if patches:
          for patch in patches:
              rctx.patch(patch, strip = rctx.attr.patch_strip)
@@ -17,11 +17,17 @@ and applied after rules_python is fetched.
 +    # exist in nix. Use patchelf to set the correct dynamic linker.
 +    nix_dynamic_linker = rctx.os.environ.get("NIX_DYNAMIC_LINKER", "")
 +    if nix_dynamic_linker and "linux" in platform:
++        # Keep pristine copies so fetchAttrs.installPhase can restore them:
++        # patchelf output depends on the patchelf version and the glibc store
++        # path name, which must not leak into the fixed-output archive.
 +        python_bin = "bin/python{}.{}".format(*python_version_info[:2])
++        rctx.execute(["cp", "-p", python_bin, python_bin + ".nix-unpatched"])
 +        res = rctx.execute(["patchelf", "--set-interpreter", nix_dynamic_linker, python_bin])
 +        if res.return_code != 0:
++            rctx.delete(python_bin + ".nix-unpatched")
 +            # Also try the install-only layout
 +            python_bin = "python/bin/python{}.{}".format(*python_version_info[:2])
++            rctx.execute(["cp", "-p", python_bin, python_bin + ".nix-unpatched"])
 +            rctx.execute(["patchelf", "--set-interpreter", nix_dynamic_linker, python_bin])
 +        # Also patch shared libraries
 +        rctx.execute(["find", ".", "-name", "*.so*", "-exec", "patchelf", "--set-interpreter", nix_dynamic_linker, "{}", ";"], quiet = True)
diff --git a/pkgs/by-name/xl/xla/tests/README.md b/pkgs/by-name/xl/xla/tests/README.md
index fc6c6381d051..647345e95d30 100644
--- a/pkgs/by-name/xl/xla/tests/README.md
+++ b/pkgs/by-name/xl/xla/tests/README.md
@@ -23,12 +23,19 @@ nix-build --no-out-link --expr '
 '
 ```
 
+The CUDA commands select `cudaPackages_12_9`, the only CUDA package set with a
+pinned dependency hash. This XLA pin's rules_ml_toolchain rejects CUDA releases
+newer than 13.1, and other sets report the `unsupported-cuda-toolkit` problem
+unless given a dependency hash (see below).
+
 Run the CUDA package's hardware-free installed-output checks, including its CPU
 plugin:
 
 ```sh
 nix-build --no-out-link --expr '
-  let x = (import ./. { config.allowUnfree = true; }).xla.override { cudaSupport = true; };
+  let
+    pkgs = import ./. { config.allowUnfree = true; };
+    x = pkgs.xla.override { cudaSupport = true; cudaPackages = pkgs.cudaPackages_12_9; };
   in [ x.tests.cpu x.tests.cuda.install x.tests.cuda.metadata ]
 '
 ```
@@ -39,15 +46,13 @@ capabilities:
 ```sh
 nix-build --no-out-link --expr '
   let
-    check = config: ((import ./. {
-      config = { allowUnfree = true; } // config;
-    }).xla.override { cudaSupport = true; }).tests.cuda.configure;
+    cuda = config:
+      let pkgs = import ./. { config = { allowUnfree = true; } // config; };
+      in pkgs.xla.override { cudaSupport = true; cudaPackages = pkgs.cudaPackages_12_9; };
   in [
-    (check {})
-    (check { cudaCapabilities = [ "8.0" "8.9" ]; cudaForwardCompat = false; })
-    ((import ./. { config.allowUnfree = true; }).xla.override {
-      cudaSupport = true;
-    }).tests.cuda.configureOverride
+    (cuda {}).tests.cuda.configure
+    (cuda { cudaCapabilities = [ "8.0" "8.9" ]; cudaForwardCompat = false; }).tests.cuda.configure
+    (cuda {}).tests.cuda.configureOverride
   ]
 '
 ```
@@ -65,7 +70,8 @@ The lightweight checker uses only Python and synthetic repository fixtures:
 
 ```sh
 nix-build --no-out-link --expr '
-  ((import ./. { config.allowUnfree = true; }).xla.override { cudaSupport = true; }).tests.cuda.configureChecker
+  let pkgs = import ./. { config.allowUnfree = true; };
+  in (pkgs.xla.override { cudaSupport = true; cudaPackages = pkgs.cudaPackages_12_9; }).tests.cuda.configureChecker
 '
 ```
 
@@ -74,7 +80,9 @@ NVIDIA GPU and matching host driver:
 
 ```sh
 nix-build --no-out-link --expr '
-  let x = (import ./. { config.allowUnfree = true; }).xla.override { cudaSupport = true; };
+  let
+    pkgs = import ./. { config.allowUnfree = true; };
+    x = pkgs.xla.override { cudaSupport = true; cudaPackages = pkgs.cudaPackages_12_9; };
   in [ x.tests.cuda.pjrt x.tests.cuda.nccl x.tests.cuda.hlo ]
 '
 ```
@@ -83,7 +91,8 @@ For an interactive run of the same PJRT suite, select its tester:
 
 ```sh
 tester=$(nix-build --no-out-link --expr '
-  ((import ./. { config.allowUnfree = true; }).xla.override { cudaSupport = true; }).testers.cuda.pjrt
+  let pkgs = import ./. { config.allowUnfree = true; };
+  in (pkgs.xla.override { cudaSupport = true; cudaPackages = pkgs.cudaPackages_12_9; }).testers.cuda.pjrt
 ')
 "$tester/bin/xla-pjrt-cuda" "$PWD/pjrt-logs"
 ```
@@ -112,7 +121,7 @@ static cudart, NVVM, NVML stubs, cuDNN, and NCCL. XLA's downloaded CCCL 3.2.0,
 Clang 18.1.8, NVSHMEM 3.2.5, and build-only real user-mode driver remain pinned.
 
 Capabilities may change the dependency derivation identity through selected NCCL,
-but the normalized fixed-output content and store path remain capability-independent.
+but the fixed-output content and store path remain capability-independent.
 A different CUDA/cuDNN manifest requires an explicit dependency hash override:
 
 ```nix
diff --git a/pkgs/by-name/xl/xla/tests/eval.nix b/pkgs/by-name/xl/xla/tests/eval.nix
index d860cf0f3a0c..cdab723ee16c 100644
--- a/pkgs/by-name/xl/xla/tests/eval.nix
+++ b/pkgs/by-name/xl/xla/tests/eval.nix
@@ -12,18 +12,27 @@ let
   };
   unfree = import nixpkgs { config.allowUnfree = true; };
   cpu = free.xla.override { cudaSupport = false; };
-  gpu = unfree.xla.override { cudaSupport = true; };
+  # The default CUDA release is newer than this XLA pin's rules_ml_toolchain supports.
+  gpu = unfree.xla.override {
+    cudaSupport = true;
+    cudaPackages = unfree.cudaPackages_12_9;
+  };
   rejected = builtins.tryEval ((free.xla.override { cudaSupport = true; }).drvPath);
   configured =
     capabilities: forwardCompat:
-    (import nixpkgs {
-      config = {
-        allowUnfree = true;
-        cudaCapabilities = capabilities;
-        cudaForwardCompat = forwardCompat;
+    let
+      pkgs = import nixpkgs {
+        config = {
+          allowUnfree = true;
+          cudaCapabilities = capabilities;
+          cudaForwardCompat = forwardCompat;
+        };
       };
-    }).xla.override
-      { cudaSupport = true; };
+    in
+    pkgs.xla.override {
+      cudaSupport = true;
+      cudaPackages = pkgs.cudaPackages_12_9;
+    };
   forward = configured [ "8.0" "8.9" ] true;
   noForward = configured [ "8.0" "8.9" ] false;
   ordered = configured [ "9.0" "8.0" ] true;
@@ -68,6 +77,7 @@ let
   gpuExpected = unfree.callPackage ./default.nix {
     xla = gpuOverridden;
     cudaSupport = true;
+    cudaPackages = unfree.cudaPackages_12_9;
   };
 in
 assert (builtins.tryEval cpu.drvPath).success;
@@ -76,7 +86,7 @@ assert builtins.all (license: license.free) cpu.meta.license;
 assert builtins.elem unfree.lib.licenses.nvidiaCudaRedist gpu.meta.license;
 assert builtins.all (
   license: builtins.elem license gpu.meta.license
-) unfree.cudaPackages.cudnn.meta.license;
+) unfree.cudaPackages_12_9.cudnn.meta.license;
 assert cpu.tests.cuda == { } && cpu.testers.cuda == { };
 assert gpu.tests.cuda.pjrt.requiredSystemFeatures == [ "cuda" ];
 assert gpu.tests.cuda.hlo.requiredSystemFeatures == [ "cuda" ];
@@ -94,16 +104,16 @@ assert hasCapabilities "sm_90,compute_80" ordered;
 assert hasCapabilities "compute_90a" accelerated;
 assert hasCapabilities "sm_75,sm_80,sm_86,sm_89,sm_90,sm_100,compute_120" selected;
 assert !(familyRejected false).success && !(familyRejected true).success;
-assert unfree.lib.hasInfix "--cuda_version=12.9.1" gpu.preConfigure;
-assert unfree.lib.hasInfix "--cudnn_version=9.22.0" gpu.preConfigure;
-assert hasCompiledDefault unfree.cudaPackages.cuda_nvcc gpu;
-assert !(containsPath unfree.cudaPackages.cuda_nvcc cpu.postConfigure);
+assert unfree.lib.hasInfix "--cuda_version=12.9.2" gpu.preConfigure;
+assert unfree.lib.hasInfix "--cudnn_version=9.27.0" gpu.preConfigure;
+assert hasCompiledDefault unfree.cudaPackages_12_9.cuda_nvcc gpu;
+assert !(containsPath unfree.cudaPackages_12_9.cuda_nvcc cpu.postConfigure);
 assert !(builtins.tryEval selected.drvPath).success;
 assert (builtins.tryEval selectedWithHash.drvPath).success;
 assert selectedConfigureOverride.success;
 assert selectedWithHash.tests.cuda.configureOverride.deps.drvPath == selectedWithHash.deps.drvPath;
 assert selectedWithHash.testers.cuda.pjrt.drvPath == selectedExpected.testers.cuda.pjrt.drvPath;
-assert unfree.lib.hasInfix "--cuda_version=12.8.1" selectedWithHash.preConfigure;
+assert unfree.lib.hasInfix "--cuda_version=12.8.2" selectedWithHash.preConfigure;
 assert hasCompiledDefault unfree.cudaPackages_12_8.cuda_nvcc selectedWithHash;
 assert forward.deps.outPath == gpu.deps.outPath;
 assert noForward.deps.outPath == gpu.deps.outPath;
