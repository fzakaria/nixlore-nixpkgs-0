From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tensorflow: 2.21.0 -> 2.22.0
Date: Mon, 30 Nov 2026 21:25:59 +0000
Message-ID: <595805.patch.7f3dc5a73945@nixpkgs.nixlore.dev>
In-Reply-To: <595805@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805/commits/7f3dc5a739452a0e9d74e44b7d48b39ee3e6f24e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/tensorflow/compare/v2.21.0...v2.22.0
Changelog: https://github.com/tensorflow/tensorflow/releases/tag/v2.22.0

- Add wheels for Python 3.14
- Drop the obsolete postInstall: pywrap_dlopen_global_flags.py is no longer shipped
- Don't depend on google-pasta on Python >= 3.14 (broken there, only used by tf_upgrade_v2)
- Remove unused isPy3k/mock inputs

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/tensorflow/bin.nix         |  53 +++++----
 .../tensorflow/binary-hashes.nix              | 106 ++++++++++++------
 .../python-modules/tensorflow/prefetcher.sh   |  18 ++-
 3 files changed, 116 insertions(+), 61 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index e924159df5f9..ce84c1fae818 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchurl,
+  pythonAtLeast,
 
   # buildInputs
   llvmPackages,
@@ -30,8 +31,6 @@
   termcolor,
   typing-extensions,
   wrapt,
-  isPy3k,
-  mock,
 
   config,
   cudaSupport ? config.cudaSupport,
@@ -52,8 +51,14 @@ let
 
   isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
 
-  pyVerNoDot = lib.strings.stringAsChars (x: lib.optionalString (x != ".") x) python.pythonVersion;
-  cuda = lib.optionalString cudaSupport (if isCudaJetson then "_jetson" else "_gpu");
+  # Free-threaded interpreters need cp3XXt wheels, which upstream does not provide
+  pyVerNoDot =
+    lib.replaceStrings [ "." ] [ "" ] python.pythonVersion
+    + lib.optionalString python.isFreeThreaded "t";
+  # The wheels dlopen CUDA libraries of a specific major version
+  cuda = lib.optionalString cudaSupport (
+    if isCudaJetson then "_jetson" else "_cuda${cudaPackages.cudaMajorVersion}"
+  );
   key = "${stdenv.system}_${pyVerNoDot}${cuda}";
 in
 buildPythonPackage (finalAttrs: {
@@ -80,6 +85,10 @@ buildPythonPackage (finalAttrs: {
   pythonRemoveDeps = [
     "libclang"
     "keras"
+  ]
+  # google-pasta is broken on python>=3.14 and only used by the tf_upgrade_v2 migration tool
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    "google_pasta"
   ];
   pythonRelaxDeps = [
     "h5py"
@@ -89,7 +98,6 @@ buildPythonPackage (finalAttrs: {
     astunparse
     flatbuffers
     gast
-    google-pasta
     grpcio
     h5py
     clang
@@ -105,13 +113,19 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
     wrapt
   ]
-  ++ lib.optional (!isPy3k) mock;
+  ++ lib.optionals (!pythonAtLeast "3.14") [
+    google-pasta
+  ];
 
-  # Don't set RTLD_GLOBAL by removing file only meant to ship in static builds.
-  # https://github.com/tensorflow/tensorflow/commit/5720ab7845de0b2a2e2f5fdf547d2515d39a20b9
-  postInstall = ''
-    rm $out/${python.sitePackages}/tensorflow/python/pywrap_dlopen_global_flags.py
-  '';
+  postInstall =
+    # This is a wrapper around `tensorboard.main` which collides with the actual `tensorboard` package
+    ''
+      rm $out/bin/tensorboard
+    ''
+    # Requires google-pasta, which is broken on python>=3.14
+    + lib.optionalString (pythonAtLeast "3.14") ''
+      rm $out/bin/tf_upgrade_v2
+    '';
 
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
@@ -130,25 +144,26 @@ buildPythonPackage (finalAttrs: {
   '';
 
   postFixup =
-    # When using the cpu-only wheel, the final package will be named `tensorflow_cpu`.
-    # Then, in each package requiring `tensorflow`, our pythonRuntimeDepsCheck will fail with:
-    # importlib.metadata.PackageNotFoundError: No package metadata was found for tensorflow
-    # Hence, we manually rename the package to `tensorflow`.
-    lib.optionalString ((builtins.match ".*tensorflow_cpu.*" finalAttrs.src.url) != null) ''
+    let
+      distName = lib.head (lib.splitString "-" (baseNameOf finalAttrs.src.url));
+    in
+    # The cpu-only and CUDA 13 wheels are named `tensorflow_cpu` and `tensorflow_cuda13`.
+    # Rename them to `tensorflow`, as expected by the pythonRuntimeDepsCheck of dependent packages.
+    lib.optionalString (distName != "tensorflow") ''
       (
         cd $out/${python.sitePackages}
 
         dest="tensorflow-${finalAttrs.version}.dist-info"
 
-        mv tensorflow_cpu-${finalAttrs.version}.dist-info "$dest"
+        mv ${distName}-${finalAttrs.version}.dist-info "$dest"
 
         (
           cd "$dest"
 
           substituteInPlace METADATA \
-            --replace-fail "tensorflow_cpu" "tensorflow"
+            --replace-fail "${distName}" "tensorflow"
           substituteInPlace RECORD \
-            --replace-fail "tensorflow_cpu" "tensorflow"
+            --replace-fail "${distName}" "tensorflow"
         )
       )
     ''
diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
index a8f5f1fe6e5d..47bc168e3efb 100644
--- a/pkgs/development/python-modules/tensorflow/binary-hashes.nix
+++ b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
@@ -1,72 +1,104 @@
 {
-  version = "2.21.0";
+  version = "2.22.0";
   version_jetson = "2.16.1+nv24.08";
   x86_64-linux_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow_cpu-2.21.0-cp310-cp310-manylinux_2_27_x86_64.whl";
-    hash = "sha256-0UPpL1wGYc36JurKj3PNLv0OxTpor43sgvWEuo6xS4M=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp310-cp310-manylinux_2_27_x86_64.whl";
+    hash = "sha256-MfIRQKKTyUJbYk7Vm0cnQeYdjbS8zWuCS+oK2iGcD/g=";
   };
   x86_64-linux_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow_cpu-2.21.0-cp311-cp311-manylinux_2_27_x86_64.whl";
-    hash = "sha256-K4R9IXsC7ncx7ZFDHa8yUNqgGWw8lGFNI74nIy5uW2w=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-hlDzD314NEyNAWndPz4n3JGJcMJ/dP5rc8cd1U/j1z4=";
   };
   x86_64-linux_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow_cpu-2.21.0-cp312-cp312-manylinux_2_27_x86_64.whl";
-    hash = "sha256-3Miv0ykw5C1SlrbuGQeLdzcGgwr06pf75QO59eD4IMs=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-Nk+y+zsic/lIloXsxDNyBo84gzn7vhWmY3945gslMzQ=";
   };
   x86_64-linux_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow_cpu-2.21.0-cp313-cp313-manylinux_2_27_x86_64.whl";
-    hash = "sha256-Ba98JtNfTekQtVmMe1B+OYGDGnsPR/7ZpAXZldUdd5M=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-ZU3CeAnsDC5Aw+kykZsnPKgeT3ZOKY51zN99OR3ytns=";
   };
-  x86_64-linux_310_gpu = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp310-cp310-manylinux_2_27_x86_64.whl";
-    hash = "sha256-d8bymOaV6h0oPN19MPjZdTDMbpLBOVqd26uXccmSM6Q=";
+  x86_64-linux_314 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cpu-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-pseZhxX7Km2PCKVjb5KWEKYtSKGSQoYFc2omONBtIo0=";
   };
-  x86_64-linux_311_gpu = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp311-cp311-manylinux_2_27_x86_64.whl";
-    hash = "sha256-kFb7yboEI1gQtxrmy9lYoZbogE+1O7z/vz4jtWFV8SQ=";
+  x86_64-linux_310_cuda12 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-manylinux_2_27_x86_64.whl";
+    hash = "sha256-QCwlivyu82Cz+9ZYBXo2thcmRoxmPbcmNim432ALZNM=";
   };
-  x86_64-linux_312_gpu = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp312-cp312-manylinux_2_27_x86_64.whl";
-    hash = "sha256-s7lWQ8TnDrklg5k4+zXL4ULzF+yEr2hE7mFRNxO7E8A=";
+  x86_64-linux_311_cuda12 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-hGqGBSV+yS+5USmHFek8Vt71wJjq7beamwZW9EjEwWM=";
   };
-  x86_64-linux_313_gpu = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp313-cp313-manylinux_2_27_x86_64.whl";
-    hash = "sha256-6djajcq5ZQ77RfAyunCvLwFvkH5uDGvaKd0QG7qUVAY=";
+  x86_64-linux_312_cuda12 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-8n/gzEQTHIiUOrWaGz+TOcC+fJuDuFQLVHOHyJAMfa4=";
+  };
+  x86_64-linux_313_cuda12 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-v885Sh4/V7sH54vBztQQ5rbjEH6ITTXKcv8xx8CEdK0=";
+  };
+  x86_64-linux_314_cuda12 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-TqS7xQTWwQGLXDn/mlukDI8wja7sbg1Tar5v8huHRSU=";
+  };
+  x86_64-linux_311_cuda13 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp311-cp311-manylinux_2_27_x86_64.whl";
+    hash = "sha256-VMWhZkgSyx7xvGv4BXZXoUsREWiylXkk8ZNLD91JnWo=";
+  };
+  x86_64-linux_312_cuda13 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp312-cp312-manylinux_2_27_x86_64.whl";
+    hash = "sha256-L3OGMtOTXGSOLEbaNBYclPRPJLZSZLOnfBwnvJdhEh8=";
+  };
+  x86_64-linux_313_cuda13 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp313-cp313-manylinux_2_27_x86_64.whl";
+    hash = "sha256-I9nG7ZbqkGzSPQmVYbBevR7hvwdscWmI6y7826kuI1w=";
+  };
+  x86_64-linux_314_cuda13 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow_cuda13-2.22.0-cp314-cp314-manylinux_2_27_x86_64.whl";
+    hash = "sha256-MPqXQIkmXujeZEmpuXTOFg5Qx6fflvA4trVem0OU7QA=";
   };
   aarch64-linux_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp310-cp310-manylinux_2_27_aarch64.whl";
-    hash = "sha256-fJeTiyXPcMgK6GGZMfhavN7iqy6yVsIFEgLts7ieml0=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-manylinux_2_27_aarch64.whl";
+    hash = "sha256-pMokNHALskOTPwzL4UnNlFr7FwyLrwg2CGBDKaLs22s=";
   };
   aarch64-linux_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp311-cp311-manylinux_2_27_aarch64.whl";
-    hash = "sha256-SySsoW1Sejzxw39yDATEhMPSD00P36mGMqyLnzvm61w=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-manylinux_2_27_aarch64.whl";
+    hash = "sha256-WCptznL53BtvnpdezJUkRTWtQwqkJLQ1X46XLY2dJO0=";
   };
   aarch64-linux_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp312-cp312-manylinux_2_27_aarch64.whl";
-    hash = "sha256-sH0Vc3QGUziY42x+95RLG+GOkCjcUhuSKZUsU3u8VVI=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-manylinux_2_27_aarch64.whl";
+    hash = "sha256-moahdfPcHP+PVQqGH+QPrk6ywWHMMA56+yNkM7yDjkg=";
   };
   aarch64-linux_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp313-cp313-manylinux_2_27_aarch64.whl";
-    hash = "sha256-oQq9+4sRiSEMJRAho/FTt8zFKo5lITUfPcMzHoulk+A=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-manylinux_2_27_aarch64.whl";
+    hash = "sha256-K1GWlmn0TEjRZFCWl1hnFRVrsd2DdD0SGubEL3prl6s=";
+  };
+  aarch64-linux_314 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-manylinux_2_27_aarch64.whl";
+    hash = "sha256-4PbUBSpVUJz4BIX/MGLCoiNLSSenW60ClEYZgR8oypQ=";
   };
   aarch64-linux_310_jetson = {
     url = "https://developer.download.nvidia.com/compute/redist/jp/v61/tensorflow/tensorflow-2.16.1+nv24.08-cp310-cp310-linux_aarch64.whl";
     hash = "sha256-7jzTPCT3XsnUKVgEma6ce/3LSoM7TpLos7EJJln7KHw=";
   };
   aarch64-darwin_310 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp310-cp310-macosx_12_0_arm64.whl";
-    hash = "sha256-ZGJjKIng6c4UVbIIyHuGqMFU6JlAfvfUJu8exxZH9WU=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp310-cp310-macosx_12_0_arm64.whl";
+    hash = "sha256-RlA63V9f0T8A0h3h6AWQ8Kqo4nARBmgJQW1R5XXTik4=";
   };
   aarch64-darwin_311 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp311-cp311-macosx_12_0_arm64.whl";
-    hash = "sha256-UfRvSAYTnQH8eSDMcqTHWHb4Bkm/QP8IOrYhLOtDyog=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp311-cp311-macosx_12_0_arm64.whl";
+    hash = "sha256-tbV2l0kDEPj8F4qMhtbVUi66XxQbp+4Zihs5gDZb5RY=";
   };
   aarch64-darwin_312 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp312-cp312-macosx_12_0_arm64.whl";
-    hash = "sha256-VuzX1HQprL4d8mlNULdb+fw5laySyzZ82a9sR4Dq1xI=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp312-cp312-macosx_12_0_arm64.whl";
+    hash = "sha256-q21/CX2jRke0Gr3LSuTN+VrgLUQOdPuHSVBGBriF+Eg=";
   };
   aarch64-darwin_313 = {
-    url = "https://storage.googleapis.com/tensorflow/versions/%222.21.0%22/tensorflow-2.21.0-cp313-cp313-macosx_12_0_arm64.whl";
-    hash = "sha256-oUXtRsWBkrfD+ZFtBwyvT2r8bcflUR+D3Zdnf0xJR/Q=";
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp313-cp313-macosx_12_0_arm64.whl";
+    hash = "sha256-VQnON1IiDSIlsGpPVQyxejem0O/A4HxrpSe6M+jCz/w=";
+  };
+  aarch64-darwin_314 = {
+    url = "https://storage.googleapis.com/tensorflow/versions/%222.22.0%22/tensorflow-2.22.0-cp314-cp314-macosx_12_0_arm64.whl";
+    hash = "sha256-5A27ELo6pOfkaEVNRtedhsXLVN93XnkIKiG778iqhJ0=";
   };
 }
diff --git a/pkgs/development/python-modules/tensorflow/prefetcher.sh b/pkgs/development/python-modules/tensorflow/prefetcher.sh
index 9885c16144f6..a6d69618c7dc 100755
--- a/pkgs/development/python-modules/tensorflow/prefetcher.sh
+++ b/pkgs/development/python-modules/tensorflow/prefetcher.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env bash
 
-version="2.21.0"
+version="2.22.0"
 version_jetson="2.16.1+nv24.08"
 
 bucket="https://storage.googleapis.com/tensorflow/versions/%22${version}%22"
@@ -14,19 +14,27 @@ url_and_key_list=(
 "x86_64-linux_311 $bucket/tensorflow_cpu-${version}-cp311-cp311-manylinux_2_27_x86_64.whl"
 "x86_64-linux_312 $bucket/tensorflow_cpu-${version}-cp312-cp312-manylinux_2_27_x86_64.whl"
 "x86_64-linux_313 $bucket/tensorflow_cpu-${version}-cp313-cp313-manylinux_2_27_x86_64.whl"
-"x86_64-linux_310_gpu $bucket/tensorflow-${version}-cp310-cp310-manylinux_2_27_x86_64.whl"
-"x86_64-linux_311_gpu $bucket/tensorflow-${version}-cp311-cp311-manylinux_2_27_x86_64.whl"
-"x86_64-linux_312_gpu $bucket/tensorflow-${version}-cp312-cp312-manylinux_2_27_x86_64.whl"
-"x86_64-linux_313_gpu $bucket/tensorflow-${version}-cp313-cp313-manylinux_2_27_x86_64.whl"
+"x86_64-linux_314 $bucket/tensorflow_cpu-${version}-cp314-cp314-manylinux_2_27_x86_64.whl"
+"x86_64-linux_310_cuda12 $bucket/tensorflow-${version}-cp310-cp310-manylinux_2_27_x86_64.whl"
+"x86_64-linux_311_cuda12 $bucket/tensorflow-${version}-cp311-cp311-manylinux_2_27_x86_64.whl"
+"x86_64-linux_312_cuda12 $bucket/tensorflow-${version}-cp312-cp312-manylinux_2_27_x86_64.whl"
+"x86_64-linux_313_cuda12 $bucket/tensorflow-${version}-cp313-cp313-manylinux_2_27_x86_64.whl"
+"x86_64-linux_314_cuda12 $bucket/tensorflow-${version}-cp314-cp314-manylinux_2_27_x86_64.whl"
+"x86_64-linux_311_cuda13 $bucket/tensorflow_cuda13-${version}-cp311-cp311-manylinux_2_27_x86_64.whl"
+"x86_64-linux_312_cuda13 $bucket/tensorflow_cuda13-${version}-cp312-cp312-manylinux_2_27_x86_64.whl"
+"x86_64-linux_313_cuda13 $bucket/tensorflow_cuda13-${version}-cp313-cp313-manylinux_2_27_x86_64.whl"
+"x86_64-linux_314_cuda13 $bucket/tensorflow_cuda13-${version}-cp314-cp314-manylinux_2_27_x86_64.whl"
 "aarch64-linux_310 $bucket/tensorflow-${version}-cp310-cp310-manylinux_2_27_aarch64.whl"
 "aarch64-linux_311 $bucket/tensorflow-${version}-cp311-cp311-manylinux_2_27_aarch64.whl"
 "aarch64-linux_312 $bucket/tensorflow-${version}-cp312-cp312-manylinux_2_27_aarch64.whl"
 "aarch64-linux_313 $bucket/tensorflow-${version}-cp313-cp313-manylinux_2_27_aarch64.whl"
+"aarch64-linux_314 $bucket/tensorflow-${version}-cp314-cp314-manylinux_2_27_aarch64.whl"
 "aarch64-linux_310_jetson $bucket_jetson/tensorflow-${version_jetson}-cp310-cp310-linux_aarch64.whl"
 "aarch64-darwin_310 $bucket/tensorflow-${version}-cp310-cp310-macosx_12_0_arm64.whl"
 "aarch64-darwin_311 $bucket/tensorflow-${version}-cp311-cp311-macosx_12_0_arm64.whl"
 "aarch64-darwin_312 $bucket/tensorflow-${version}-cp312-cp312-macosx_12_0_arm64.whl"
 "aarch64-darwin_313 $bucket/tensorflow-${version}-cp313-cp313-macosx_12_0_arm64.whl"
+"aarch64-darwin_314 $bucket/tensorflow-${version}-cp314-cp314-macosx_12_0_arm64.whl"
 )
 
 hashfile=binary-hashes.nix
