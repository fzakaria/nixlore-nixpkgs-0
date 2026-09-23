From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] frigate: extract models into models attribute tree
Date: Wed, 23 Sep 2026 07:03:31 +0000
Message-ID: <566094.patch.aa1b83e8ead3@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/aa1b83e8ead366758a13823065e5799d1e26a879
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates dedicated attributes per model and exposes a `model` and a
optionally a `labelmap` attribute where useful. The idea is to collect
model build plans to make them easily accessible and referencable in your
configurations.

The explicit idea is not to cache on cache.nixos.org, because they are
usually readily availalbe as FODs or just require light conversions that
everyone should be able to handle on their own machine or build pipeline.

This now also packages the converted ssdlite mobilnet v2 model for
OpenVINO based setups, though I would recommend looking into YOLO models
at this time.
---
 .../package.nix                               | 14 ++++
 .../ssdlite_mobilenet_v2_coco/package.nix     | 64 ++++++++++++++
 .../package.nix                               | 14 ++++
 .../yamnet_classification_v1/package.nix      | 32 +++++++
 pkgs/by-name/fr/frigate/package.nix           | 83 +++++++++----------
 5 files changed, 164 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/fr/frigate/models/edgetpu/ssdlite_mobiledet_coco_qat_postprocess/package.nix
 create mode 100644 pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
 create mode 100644 pkgs/by-name/fr/frigate/models/tflite/ssdlite_mobiledet_coco_qat_postprocess/package.nix
 create mode 100644 pkgs/by-name/fr/frigate/models/tflite/yamnet_classification_v1/package.nix

diff --git a/pkgs/by-name/fr/frigate/models/edgetpu/ssdlite_mobiledet_coco_qat_postprocess/package.nix b/pkgs/by-name/fr/frigate/models/edgetpu/ssdlite_mobiledet_coco_qat_postprocess/package.nix
new file mode 100644
index 000000000000..925323b6fbcb
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/models/edgetpu/ssdlite_mobiledet_coco_qat_postprocess/package.nix
@@ -0,0 +1,14 @@
+{
+  fetchurl,
+}:
+
+let
+  model = fetchurl {
+    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess_edgetpu.tflite";
+    hash = "sha256-Siviu7YU5XbVbcuRT6UnUr8PE0EVEnENNV2X+qGzVkE=";
+  };
+in
+
+model.overrideAttrs (_: {
+  passthru.model = model;
+})
diff --git a/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix b/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
new file mode 100644
index 000000000000..c961d1291e8a
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchurl,
+  frigate,
+  lib,
+  stdenv,
+  ...
+}:
+
+let
+  inherit (frigate) python3Packages;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ssdlite_mobilenet_v2_coco";
+  version = "2018_05_09";
+
+  src = fetchurl {
+    url = "http://download.tensorflow.org/models/object_detection/ssdlite_mobilenet_v2_coco_2018_05_09.tar.gz";
+    hash = "sha256-VCRFzOg02/u33xmRQl1HXoWi1+xoxgpPJiuxiqwQyLI=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.openvino
+  ];
+
+  postPatch = ''
+    cp --no-preserve=mode ${frigate.src}/docker/main/build_ov_model.py .
+    substituteInPlace build_ov_model.py \
+      --replace-fail "/models/${finalAttrs.pname}_${finalAttrs.version}" "./" \
+      --replace-fail "/models/" "dist/"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir dist
+    python3 build_ov_model.py
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp dist/*.{bin,xml} $out/
+    runHook postInstall
+  '';
+
+  passthru = {
+    model = "${finalAttrs.finalPackage}/ssdlite_mobilnet_v2.xml";
+    labelmap = fetchurl {
+      url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
+      hash = "sha256-cQBhlxYm2yS6s7rm/06c5uZmUFZZkBI/P4bxLThbN9E=";
+      # https://github.com/blakeblackshear/frigate/commit/8ac3114f9a014356272b8a44b752e82df342f245
+      postFetch = ''
+        sed -i "s/truck/car/g" $out
+      '';
+    };
+  };
+
+  meta = {
+    description = "Object detection model trained on the COCO dataset.";
+    license = lib.licenses.asl20;
+    homepage = "https://www.kaggle.com/models/tensorflow/ssdlite-mobilenet-v2/";
+  };
+})
diff --git a/pkgs/by-name/fr/frigate/models/tflite/ssdlite_mobiledet_coco_qat_postprocess/package.nix b/pkgs/by-name/fr/frigate/models/tflite/ssdlite_mobiledet_coco_qat_postprocess/package.nix
new file mode 100644
index 000000000000..a9399e969a32
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/models/tflite/ssdlite_mobiledet_coco_qat_postprocess/package.nix
@@ -0,0 +1,14 @@
+{
+  fetchurl,
+}:
+
+let
+  model = fetchurl {
+    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess.tflite";
+    hash = "sha256-kLszpjTgQZFMwYGapd+ZgY5sOWxNLblSwP16nP/Eck8=";
+  };
+in
+
+model.overrideAttrs (_: {
+  passthru.model = model;
+})
diff --git a/pkgs/by-name/fr/frigate/models/tflite/yamnet_classification_v1/package.nix b/pkgs/by-name/fr/frigate/models/tflite/yamnet_classification_v1/package.nix
new file mode 100644
index 000000000000..255d8f4d1b2e
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/models/tflite/yamnet_classification_v1/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchzip,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yamnet_classification_v1";
+  version = "0-unstable";
+
+  src = fetchzip {
+    url = "https://www.kaggle.com/api/v1/models/google/yamnet/tfLite/classification-tflite/1/download";
+    extension = "tar.gz";
+    hash = "sha256-FRL0lpbjgAV7HlaZIR1Hf/hr1bcfSMSeYdeGzMYpDf0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    mv 1.tflite $out/yamnet_classification_v1.tflite
+    runHook postInstall
+  '';
+
+  passthru.model = "${finalAttrs.finalPackage}/${finalAttrs.pname}.tflite";
+
+  meta = {
+    homepage = "https://www.kaggle.com/models/google/yamnet/tfLite/classification-tflite";
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index e60770f91fbc..bdf4fb1931d4 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -1,17 +1,16 @@
 {
-  lib,
-  stdenv,
-  replaceVars,
   addDriverRunpath,
   callPackage,
-  python313Packages,
   fetchFromGitHub,
   rustPlatform,
-  fetchurl,
   ffmpeg-headless,
-  sqlite-vec,
   frigate,
+  lib,
   nixosTests,
+  python313Packages,
+  replaceVars,
+  sqlite-vec,
+  stdenv,
 }:
 
 let
@@ -61,33 +60,6 @@ let
   );
 
   inherit (python3Packages) python;
-
-  # Tensorflow audio model
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L125
-  tflite_audio_model = fetchurl {
-    url = "https://www.kaggle.com/api/v1/models/google/yamnet/tfLite/classification-tflite/1/download";
-    hash = "sha256-G5cbITJ2AnOl+49dxQToZ4OyeFO7MTXVVa4G8eHjZfM=";
-  };
-
-  # Tensorflow Lite models
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L115-L117
-  tflite_cpu_model = fetchurl {
-    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess.tflite";
-    hash = "sha256-kLszpjTgQZFMwYGapd+ZgY5sOWxNLblSwP16nP/Eck8=";
-  };
-  tflite_edgetpu_model = fetchurl {
-    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess_edgetpu.tflite";
-    hash = "sha256-Siviu7YU5XbVbcuRT6UnUr8PE0EVEnENNV2X+qGzVkE=";
-  };
-
-  # TODO: OpenVino model
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L64-L77
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L120-L123
-  # Convert https://www.kaggle.com/models/tensorflow/ssdlite-mobilenet-v2 with https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/build_ov_model.py into OpenVino IR format
-  coco_91cl_bkgr = fetchurl {
-    url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
-    hash = "sha256-5Cj2vEiWR8Z9d2xBmVoLZuNRv4UOuxHSGZQWTJorXUQ=";
-  };
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "frigate";
@@ -158,16 +130,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace frigate/db/sqlitevecq.py \
       --replace-fail "/usr/local/lib/vec0" "${lib.getLib sqlite-vec}/lib/vec0${stdenv.hostPlatform.extensions.sharedLibrary}"
 
-    # provide default paths for models and maps that are shipped with frigate
+    # hardcoded default models shipped with Frigate
     substituteInPlace frigate/config/config.py \
-      --replace-fail "/cpu_model.tflite" "${tflite_cpu_model}" \
-      --replace-fail "/edgetpu_model.tflite" "${tflite_edgetpu_model}"
+      --replace-fail "/cpu_model.tflite" "${frigate.models.tflite.ssdlite_mobiledet_coco_qat_postprocess}" \
+      --replace-fail "/edgetpu_model.tflite" "${frigate.models.edgetpu.ssdlite_mobiledet_coco_qat_postprocess}" \
+      --replace-fail "/openvino-model/ssdlite_mobilenet_v2.xml" "${frigate.models.openvino.ssdlite_mobilenet_v2_coco.model}" \
+      --replace-fail "/openvino-model/coco_91cl_bkgr.txt" "${frigate.models.openvino.ssdlite_mobilenet_v2_coco.labelmap}"
 
     substituteInPlace frigate/detectors/detector_config.py \
       --replace-fail "/labelmap.txt" "${placeholder "out"}/share/frigate/labelmap.txt"
 
     substituteInPlace frigate/events/audio.py \
-      --replace-fail "/cpu_audio_model.tflite" "${placeholder "out"}/share/frigate/cpu_audio_model.tflite" \
+      --replace-fail "/cpu_audio_model.tflite" "${frigate.models.tflite.yamnet_classification_v1.model}" \
       --replace-fail "/audio-labelmap.txt" "${placeholder "out"}/share/frigate/audio-labelmap.txt"
   '';
 
@@ -254,11 +228,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mkdir -p $out/share/frigate
     cp -R {migrations,labelmap.txt,audio-labelmap.txt} $out/share/frigate/
 
-    tar --extract --gzip --file ${tflite_audio_model}
-    cp --no-preserve=mode ./1.tflite $out/share/frigate/cpu_audio_model.tflite
-
-    cp --no-preserve=mode ${coco_91cl_bkgr} $out/share/frigate/coco_91cl_bkgr.txt
-    sed -i 's/truck/car/g' $out/share/frigate/coco_91cl_bkgr.txt
+    ln -s ${frigate.models.tflite.yamnet_classification_v1.model} $out/share/frigate/cpu_audio_model.tflite
 
     runHook postInstall
   '';
@@ -286,13 +256,40 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
-    inherit python;
+    inherit python python3Packages;
     pythonPath =
       (python3Packages.makePythonPath finalAttrs.finalPackage.dependencies)
       + ":${frigate}/${python.sitePackages}";
     web = callPackage ./web.nix {
       inherit (finalAttrs) version src;
     };
+    models = {
+      # Google Coral Accelerators as Tensorflow Delegate
+      # https://docs.frigate.video/configuration/object_detectors/#edge-tpu-detector
+      edgetpu = lib.recurseIntoAttrs (
+        lib.packagesFromDirectoryRecursive {
+          inherit callPackage;
+          directory = ./models/edgetpu;
+        }
+      );
+      # Intel OpenVINO for CPU/GPU/NPU
+      # https://docs.frigate.video/configuration/object_detectors/#openvino-detector
+      openvino = lib.recurseIntoAttrs (
+        lib.packagesFromDirectoryRecursive {
+          inherit callPackage;
+          directory = ./models/openvino;
+        }
+      );
+      # Tensorflow Lite CPU models
+      # https://docs.frigate.video/configuration/object_detectors/#cpu-detector-not-recommended
+      # https://docs.frigate.video/configuration/audio_detectors/
+      tflite = lib.recurseIntoAttrs (
+        lib.packagesFromDirectoryRecursive {
+          inherit callPackage;
+          directory = ./models/tflite;
+        }
+      );
+    };
     tests = {
       inherit (nixosTests) frigate;
     };
