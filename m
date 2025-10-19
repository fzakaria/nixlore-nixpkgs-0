From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Sun, 19 Oct 2025 18:30:15 +0000
Message-ID: <452714.rc2443433094@nixpkgs.nixlore.dev>
In-Reply-To: <452714.rc2440702834@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.rc2440702834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2443433094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Alternative Python library for openWakeWord";
> +    homepage = "https://github.com/rhasspy/pyopen-wakeword/tree/main";
> +    changelog = "https://github.com/rhasspy/pyopen-wakeword/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ hexa ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Here's what I tried.
```patch
diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
index f81420f1e847..728610e70265 100644
--- a/pkgs/by-name/te/tensorflow-lite/package.nix
+++ b/pkgs/by-name/te/tensorflow-lite/package.nix
@@ -16,11 +16,11 @@ let
   );
   bazelDepsSha256ByBuildAndHost = {
     x86_64-linux = {
-      x86_64-linux = "sha256-61qmnAB80syYhURWYJOiOnoGOtNa1pPkxfznrFScPAo=";
-      aarch64-linux = "sha256-sOIYpp98wJRz3RGvPasyNEJ05W29913Lsm+oi/aq/Ag=";
+      x86_64-linux = "sha256-fWHMscHBDkF6bLqbhGcrDzsZ3FtcMwMyhGgTLyBXPSE=";
+      aarch64-linux = "";
     };
     aarch64-linux = {
-      aarch64-linux = "sha256-MJU4y9Dt9xJWKgw7iKW+9Ur856rMIHeFD5u05s+Q7rQ=";
+      aarch64-linux = "";
     };
   };
   bazelHostConfigName.aarch64-linux = "elinux_aarch64";
@@ -33,32 +33,34 @@ let
 in
 buildBazelPackage rec {
   name = "tensorflow-lite";
-  version = "2.13.0";
+  version = "2.20.0";
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "tensorflow";
     rev = "v${version}";
-    hash = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";
+    hash = "sha256-nGWQ+T5FmL+hZucbjQlCRTJM1i//gSzua1QxcBFeqwM=";
   };
 
-  #bazel = buildPackages.bazel_5;
-  bazel = buildPackages.bazel;
 
   nativeBuildInputs = [
     pythonEnv
     buildPackages.perl
+    buildPackages.clang
   ];
 
+  inherit (buildPackages) bazel;
+
   bazelTargets = [
-    "//tensorflow/lite:libtensorflowlite.so"
-    "//tensorflow/lite/c:tensorflowlite_c"
-    "//tensorflow/lite/tools/benchmark:benchmark_model"
-    "//tensorflow/lite/tools/benchmark:benchmark_model_performance_options"
+    "//tensorflow/lite:tensorflowlite"
+    "//tensorflow/lite/c:libtensorflowlite_c"
   ];
 
   bazelFlags = [
     "--config=opt"
+    "--config=avx_linux"
+    "--define=no_tensor_rt_support=true"
+    "--define=no_rocm_support=true"
   ]
   ++ lib.optionals (hostPlatform.system != buildPlatform.system) [
     "--config=${bazelHostConfigName.${hostPlatform.system}}"
@@ -88,7 +90,30 @@ buildBazelPackage rec {
 
   fetchAttrs.sha256 = bazelDepsSha256;
 
-  PYTHON_BIN_PATH = pythonEnv.interpreter;
+  env = {
+    PYTHON_BIN_PATH = pythonEnv.interpreter;
+    HERMETIC_PYTHON_VERSION = lib.versions.majorMinor buildPackages.python3.version;
+    TF_NEED_JEMALLOC = "1";
+    TF_NEED_KAFKA = "1";
+    TF_NEED_OPENCL_SYCL = "0";
+    TF_NEED_AWS = "1";
+    TF_NEED_GCP = "1";
+    TF_NEED_HDFS = "1";
+    TF_NEED_S3 = "1";
+    TF_ENABLE_XLA = "1";
+    TF_NEED_GDR = "0";
+    TF_NEED_VERBS = "0";
+    TF_NEED_OPENCL = "0";
+    TF_NEED_MPI = "0";
+    TF_NEED_TENSORRT = "0";
+    TF_NEED_NGRAPH = "0";
+    TF_NEED_IGNITE = "0";
+    TF_NEED_ROCM = "0";
+    TF_NEED_CUDA = "0";
+    TF_NEED_CLANG = "1";
+    TF_SET_ANDROID_WORKSPACE = "0";
+    TF_DOWNLOAD_CLANG = "0";
+  };
 
   dontAddBazelOpts = true;
   removeRulesCC = false;
@@ -99,6 +124,14 @@ buildBazelPackage rec {
     # Fix gcc-13 build failure by including missing include headers
     sed -e '1i #include <cstdint>' -i \
       tensorflow/lite/kernels/internal/spectrogram.cc
+
+    # disable PYWRAP_RULES
+    sed -i -e '/build --repo_env=USE_PYWRAP_RULES=True/d' \
+      .bazelrc \
+      third_party/xla/tensorflow.bazelrc
+
+    # wipe android dependency
+    sed -i -e '/local_config_android/d' -e '/android_workspace/d' tensorflow/workspace0.bzl
   '';
 
   preConfigure = ''
@@ -121,7 +154,5 @@ buildBazelPackage rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    # Bazel 5 was removed.
-    broken = true;
   };
 }
```
