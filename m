From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Sun, 20 Sep 2026 21:01:00 +0000
Message-ID: <565342.patch.bc60db8c25d4@nixpkgs.nixlore.dev>
In-Reply-To: <565342@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342/commits/bc60db8c25d44aa2611dcc3cb55b41c7426a40ac
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 pkgs/by-name/ph/photoprism/backend.nix        |  2 +-
 pkgs/by-name/ph/photoprism/frontend.nix       |  2 +-
 pkgs/by-name/ph/photoprism/package.nix        | 39 +++++++++++++++++--
 4 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c6db0051dfcb..c06b354fe20a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -507,3 +507,5 @@ The above example can be migrated via the following structured code block:
 
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
   If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
+
+- `services.photoprism` installations that are upgrading to version `260919-28c46a116` or later are advised to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script.
diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 2a3de8c73005..f23a2f6f8100 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -49,7 +49,7 @@ buildGoModule {
     substituteInPlace internal/commands/passwd.go --replace-fail '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-coFrVxlriIlHe06BrzuyuB297pCLEMZnGiAgActEIcM=";
+  vendorHash = "sha256-38A4GSk5sone8HFvdwZuCtbg8ww5sbjLhMoTl3m5xBM=";
 
   subPackages = [ "cmd/photoprism" ];
 
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index 90dcb7220eac..d7153c8e2b09 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -10,7 +10,7 @@ buildNpmPackage {
   inherit src version;
   pname = "photoprism-frontend";
 
-  npmDepsHash = "sha256-8vi5ETVO2t7evJRPge2Ck7iMNAOIbArNHZ8R8Nrx0o8=";
+  npmDepsHash = "sha256-guU5vVhYo5Cv+KpNyAVNmJ1kcjSkPkAz+Be4hGe4mpM=";
 
   npmWorkspace = "frontend";
 
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 8925d08a4c39..8f20cf7ea35a 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -15,17 +15,18 @@
   nixosTests,
   librsvg,
   nix-update-script,
+  fetchurl,
 }:
 
 let
-  version = "260728-bbde8f452";
+  version = "260919-28c46a116";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = "photoprism";
     repo = "photoprism";
-    rev = version;
-    hash = "sha256-NRVaTrYrYpOdeNLM+GY6Ae7jXR3uNpAVjhLWWoHCdyc=";
+    tag = version;
+    hash = "sha256-+3zLhHTpNlDoYYD1ljDii/BhzP+72y+SCec7pa/1VNs=";
   };
 
   backend = callPackage ./backend.nix { inherit src version; };
@@ -40,6 +41,16 @@ let
       stripRoot = false;
     };
 
+  fetchOnnxModel =
+    { name, hash }:
+    {
+      inherit name;
+      file = fetchurl {
+        inherit hash;
+        url = "https://dl.photoprism.app/onnx/models/${name}?${version}";
+      };
+    };
+
   # NB: needs to be a derivation with a src attribute so the update script
   # can ensure that these hashes remain up to date
   wrapModelForUpdate =
@@ -72,6 +83,16 @@ let
     hash = "sha256-zy/HcmgaHOY7FfJUY6I/yjjsMPHR2Ote9ppwqemBlfg=";
   };
 
+  sface = fetchOnnxModel {
+    name = "face_recognition_sface_2021dec.onnx";
+    hash = "sha256-C6n7+gG1JwyWYnxO94TahZkx4C8EQZyCnoNIQIfDTnk=";
+  };
+
+  yunet = fetchOnnxModel {
+    name = "face_detection_yunet_2026may.onnx";
+    hash = "sha256-66/OTjwRjWVUY0vlwnqzM7TAR6mow/rx18+TEBwi8PA=";
+  };
+
   assets_path = "$out/share/photoprism";
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -104,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     # install frontend
     ln -s ${frontend}/assets/* ${assets_path}
     rm ${assets_path}/models
-    mkdir -p ${assets_path}/models
+    mkdir -p ${assets_path}/models/{sface,yunet}
     ln -s ${frontend}/assets/models/* ${assets_path}/models/
 
     # install tensorflow models
@@ -112,6 +133,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${nsfw}/nsfw ${assets_path}/models/
     ln -s ${facenet}/facenet ${assets_path}/models/
 
+    # install onnx models
+    ln -s ${sface.file} ${assets_path}/models/sface/${sface.name}
+    ln -s ${yunet.file} ${assets_path}/models/yunet/${yunet.name}
+
     runHook postInstall
   '';
 
@@ -121,6 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
     facenet = wrapModelForUpdate facenet;
     nasnet = wrapModelForUpdate nasnet;
     nsfw = wrapModelForUpdate nsfw;
+    sface = wrapModelForUpdate sface.file;
+    yunet = wrapModelForUpdate yunet.file;
 
     tests = {
       version = testers.testVersion { package = finalAttrs.finalPackage; };
@@ -139,6 +166,10 @@ stdenv.mkDerivation (finalAttrs: {
         "nasnet"
         "--subpackage"
         "nsfw"
+        "--subpackage"
+        "sface"
+        "--subpackage"
+        "yunet"
       ];
     };
   };
