From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frigate: provide ssdlite_mobilenet_v2 for openvino
Date: Tue, 09 Sep 2025 12:32:10 +0000
Message-ID: <441450.patch.dd0a2ac62cfe@nixpkgs.nixlore.dev>
In-Reply-To: <441450@nixpkgs.nixlore.dev>
References: <441450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441450/commits/dd0a2ac62cfe6202e64bfca8cf58a3e9579b77f2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 42 ++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 63f1a1944e37..6e4a4fec549b 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -59,10 +59,42 @@ let
     hash = "sha256-Siviu7YU5XbVbcuRT6UnUr8PE0EVEnENNV2X+qGzVkE=";
   };
 
-  # TODO: OpenVino model
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L64-L77
-  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L120-L123
-  # Convert https://www.kaggle.com/models/tensorflow/ssdlite-mobilenet-v2 with https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/build_ov_model.py into OpenVino IR format
+  ssdlite_mobilenet_v2_coco-openvino = stdenv.mkDerivation {
+    pname = "ssdlite_mobilnet_v2-coco-openvino";
+    version = "2-coco-2018_05_09";
+
+    src = fetchurl {
+      url = "http://download.tensorflow.org/models/object_detection/ssdlite_mobilenet_v2_coco_2018_05_09.tar.gz";
+      hash = "sha256-VCRFzOg02/u33xmRQl1HXoWi1+xoxgpPJiuxiqwQyLI=";
+    };
+
+    nativeBuildInputs = [
+      python.pkgs.openvino
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      python3 -m openvino.tools.ovc \
+        ./frozen_inference_graph.pb \
+        --compress_to_fp16 \
+        --output_model ssdlite_mobilenet_v2
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -v ssdlite_mobilenet_v2.{bin,xml} $out/
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Object detection model trained on the COCO dataset.";
+      license = lib.licenses.asl20;
+      homepage = "https://www.kaggle.com/models/tensorflow/ssdlite-mobilenet-v2/";
+    };
+  };
+
   coco_91cl_bkgr = fetchurl {
     url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
     hash = "sha256-5Cj2vEiWR8Z9d2xBmVoLZuNRv4UOuxHSGZQWTJorXUQ=";
@@ -193,6 +225,8 @@ python3Packages.buildPythonApplication rec {
     tar --extract --gzip --file ${tflite_audio_model}
     cp --no-preserve=mode ./1.tflite $out/share/frigate/cpu_audio_model.tflite
 
+    ln -s ${ssdlite_mobilenet_v2_coco-openvino}/*.{bin,xml} $out/share/frigate/
+
     cp --no-preserve=mode ${coco_91cl_bkgr} $out/share/frigate/coco_91cl_bkgr.txt
     sed -i 's/truck/car/g' $out/share/frigate/coco_91cl_bkgr.txt
 
