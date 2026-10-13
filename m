From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: 260919-28c46a116 -> 261007-65faaae5d
Date: Tue, 13 Oct 2026 18:53:32 +0000
Message-ID: <573721.patch.6b2e018e627e@nixpkgs.nixlore.dev>
In-Reply-To: <573721@nixpkgs.nixlore.dev>
References: <573721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573721/commits/6b2e018e627e6c5262a4f8ae67a17721217a8f5a
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix  |  2 +-
 pkgs/by-name/ph/photoprism/frontend.nix |  9 +++++-
 pkgs/by-name/ph/photoprism/package.nix  | 42 ++++++++++++-------------
 3 files changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index f23a2f6f8100..74fe9099ef77 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -49,7 +49,7 @@ buildGoModule {
     substituteInPlace internal/commands/passwd.go --replace-fail '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-38A4GSk5sone8HFvdwZuCtbg8ww5sbjLhMoTl3m5xBM=";
+  vendorHash = "sha256-CJXLK4AYslnlGhbqQkAz2di299xBpkB9L5GwJ0AbVxs=";
 
   subPackages = [ "cmd/photoprism" ];
 
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index d7153c8e2b09..5120ae923cd2 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -10,10 +10,17 @@ buildNpmPackage {
   inherit src version;
   pname = "photoprism-frontend";
 
-  npmDepsHash = "sha256-guU5vVhYo5Cv+KpNyAVNmJ1kcjSkPkAz+Be4hGe4mpM=";
+  npmDepsHash = "sha256-iU81WODu0RCoCZg8Ds/R5j0Dxa9YFzBtKCvnow+bcyE=";
 
   npmWorkspace = "frontend";
 
+  preBuild = ''
+    (
+      cd frontend
+      npm rm sass-embedded
+    )
+  '';
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 8f20cf7ea35a..0c63de009fab 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -19,14 +19,14 @@
 }:
 
 let
-  version = "260919-28c46a116";
+  version = "261007-65faaae5d";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = "photoprism";
     repo = "photoprism";
     tag = version;
-    hash = "sha256-+3zLhHTpNlDoYYD1ljDii/BhzP+72y+SCec7pa/1VNs=";
+    hash = "sha256-cn+Xs4MYpvlOkrrSbYSoHuBgCfmdBDvKyRX1ovj4ppk=";
   };
 
   backend = callPackage ./backend.nix { inherit src version; };
@@ -68,26 +68,26 @@ let
       passthru.updateScript = nix-update-script { };
     };
 
+  efficientformerv2_s2 = fetchOnnxModel {
+    name = "efficientformerv2_s2.onnx";
+    hash = "sha256-fWKIrYlHPCuhGXTJwkqW4HxOPuSMUxCB8QimOA3I0Ks=";
+  };
+
   facenet = fetchModel {
     name = "facenet";
     hash = "sha256-aS5kkNhxOLSLTH/ipxg7NAa1w9X8iiG78jmloR1hpRo=";
   };
 
-  nasnet = fetchModel {
-    name = "nasnet";
-    hash = "sha256-bF25jPmZLyeSWy/CGXZE/VE2UupEG2q9Jmr0+1rUYWE=";
-  };
-
-  nsfw = fetchModel {
-    name = "nsfw";
-    hash = "sha256-zy/HcmgaHOY7FfJUY6I/yjjsMPHR2Ote9ppwqemBlfg=";
-  };
-
   sface = fetchOnnxModel {
     name = "face_recognition_sface_2021dec.onnx";
     hash = "sha256-C6n7+gG1JwyWYnxO94TahZkx4C8EQZyCnoNIQIfDTnk=";
   };
 
+  yahoo_open_nsfw = fetchOnnxModel {
+    name = "yahoo_open_nsfw.onnx";
+    hash = "sha256-dD3ewLjWpu6RL1K0c32B9NHlHlytAfI4T2ffCk04S5c=";
+  };
+
   yunet = fetchOnnxModel {
     name = "face_detection_yunet_2026may.onnx";
     hash = "sha256-66/OTjwRjWVUY0vlwnqzM7TAR6mow/rx18+TEBwi8PA=";
@@ -125,16 +125,16 @@ stdenv.mkDerivation (finalAttrs: {
     # install frontend
     ln -s ${frontend}/assets/* ${assets_path}
     rm ${assets_path}/models
-    mkdir -p ${assets_path}/models/{sface,yunet}
+    mkdir -p ${assets_path}/models/{efficientformerv2_s2,sface,yahoo_open_nsfw,yunet}
     ln -s ${frontend}/assets/models/* ${assets_path}/models/
 
     # install tensorflow models
-    ln -s ${nasnet}/nasnet ${assets_path}/models/
-    ln -s ${nsfw}/nsfw ${assets_path}/models/
     ln -s ${facenet}/facenet ${assets_path}/models/
 
     # install onnx models
+    ln -s ${efficientformerv2_s2.file} ${assets_path}/models/efficientformerv2_s2/${efficientformerv2_s2.name}
     ln -s ${sface.file} ${assets_path}/models/sface/${sface.name}
+    ln -s ${yahoo_open_nsfw.file} ${assets_path}/models/yahoo_open_nsfw/${yahoo_open_nsfw.name}
     ln -s ${yunet.file} ${assets_path}/models/yunet/${yunet.name}
 
     runHook postInstall
@@ -144,8 +144,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit backend frontend;
 
     facenet = wrapModelForUpdate facenet;
-    nasnet = wrapModelForUpdate nasnet;
-    nsfw = wrapModelForUpdate nsfw;
+    efficientformerv2_s2 = wrapModelForUpdate efficientformerv2_s2;
+    yahoo_open_nsfw = wrapModelForUpdate yahoo_open_nsfw;
     sface = wrapModelForUpdate sface.file;
     yunet = wrapModelForUpdate yunet.file;
 
@@ -161,14 +161,14 @@ stdenv.mkDerivation (finalAttrs: {
         "--subpackage"
         "frontend"
         "--subpackage"
-        "facenet"
-        "--subpackage"
-        "nasnet"
+        "efficientformerv2_s2"
         "--subpackage"
-        "nsfw"
+        "facenet"
         "--subpackage"
         "sface"
         "--subpackage"
+        "yahoo_open_nsfw"
+        "--subpackage"
         "yunet"
       ];
     };
