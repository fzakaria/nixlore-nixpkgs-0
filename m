From: "Samir Talwar" <samir@functional.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-tools: propagate config to derived images with `buildImage`
Date: Sat, 14 Nov 2026 13:18:39 +0000
Message-ID: <588170.patch.3a3beb24d0b6@nixpkgs.nixlore.dev>
In-Reply-To: <588170@nixpkgs.nixlore.dev>
References: <588170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588170/commits/3a3beb24d0b605499bc544e44fc03ed049c80d96
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildImage` currently throws away any configuration inherited from a
base image (in `fromImage`), except the environment variables, which are
appended to the derived image variables (so that if a derived image
overrides a variable, it wins).

This change merges the configuration from the base image into the
derived image with jq's `*` operator, favoring the derived image
configuration.
---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/docker-tools-propagation.nix | 56 ++++++++++++++++++++++++
 pkgs/build-support/docker/default.nix    | 14 ++++--
 3 files changed, 67 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/docker-tools-propagation.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef287a336832..de419d885055 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -575,6 +575,7 @@ in
   docker-tools-cross = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./docker-tools-cross.nix;
   docker-tools-nix-shell = runTest ./docker-tools-nix-shell.nix;
   docker-tools-overlay = runTestOn [ "x86_64-linux" ] ./docker-tools-overlay.nix;
+  docker-tools-propagation = runTestOn [ "x86_64-linux" ] ./docker-tools-propagation.nix;
   docling-serve = runTest ./docling-serve.nix;
   documentation = pkgs.callPackage ../modules/misc/documentation/test.nix { inherit nixosLib; };
   documize = runTest ./documize.nix;
diff --git a/nixos/tests/docker-tools-propagation.nix b/nixos/tests/docker-tools-propagation.nix
new file mode 100644
index 000000000000..9ac26a0566ab
--- /dev/null
+++ b/nixos/tests/docker-tools-propagation.nix
@@ -0,0 +1,56 @@
+# this test checks that configuration propagates from a base image to its derived image
+
+{ pkgs, lib, ... }:
+let
+  baseTestImage = pkgs.dockerTools.buildImage {
+    name = "config-propagation-base";
+    tag = "latest";
+    config = {
+      Cmd = [
+        (lib.getExe pkgs.bash)
+        "-c"
+        "echo $INPUT_BASE $INPUT_DERIVED"
+      ];
+      Env = [ "INPUT_BASE=foo" ];
+    };
+  };
+
+  derivedTestImage = pkgs.dockerTools.buildImage {
+    name = "config-propagation-derived";
+    tag = "latest";
+    fromImage = baseTestImage;
+    config = {
+      Env = [ "INPUT_DERIVED=bar" ];
+    };
+  };
+in
+{
+  name = "docker-tools";
+  meta = with lib.maintainers; {
+    maintainers = [
+      SamirTalwar
+    ];
+  };
+
+  nodes = {
+    docker =
+      { ... }:
+      {
+        virtualisation = {
+          diskSize = 3072;
+          docker.enable = true;
+        };
+      };
+  };
+
+  testScript = ''
+    docker.wait_for_unit("sockets.target")
+
+    with subtest("config propagation"):
+        docker.succeed(
+            "docker image load --input='${derivedTestImage}'",
+            "docker image inspect ${derivedTestImage.imageName}",
+            "docker container run --rm ${derivedTestImage.imageName} | diff /dev/stdin <(echo foo bar)",
+        )
+  '';
+}
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 262f0e29c718..378ec453f2ab 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -772,7 +772,7 @@ rec {
 
             mkdir image
             touch baseFiles
-            baseEnvs='[]'
+            baseConfig='{}'
             if [[ -n "$fromImage" ]]; then
               echo "Unpacking base image..."
               tar -C image -xpf "$fromImage"
@@ -780,7 +780,7 @@ rec {
               # Store the layers and the environment variables from the base image
               cat ./image/manifest.json  | jq -r '.[0].Layers | .[]' > layer-list
               configName="$(cat ./image/manifest.json | jq -r '.[0].Config')"
-              baseEnvs="$(cat "./image/$configName" | jq '.config.Env // []')"
+              baseConfig="$(cat "./image/$configName" | jq '.config')"
 
               # Extract the parentID from the manifest
               if [[ -n "$fromImageName" ]] && [[ -n "$fromImageTag" ]]; then
@@ -864,8 +864,14 @@ rec {
             ) | sponge layer-list
 
             # Create image json and image manifest
-            imageJson=$(cat ${baseJson} | jq '.config.Env = $baseenv + .config.Env' --argjson baseenv "$baseEnvs")
-            imageJson=$(echo "$imageJson" | jq ". + {\"rootfs\": {\"diff_ids\": [], \"type\": \"layers\"}}")
+            imageJson=$(jq  --argjson baseConfig "$baseConfig" '
+              # Prepend the provided config env to the image env.
+              .config.Env |= ($baseConfig.Env // []) + .
+              # Merge all other provided config entries with the image config. Provided config wins.
+              | .config |= $baseConfig * .
+              # Add rootfs information.
+              | . + {"rootfs": {"diff_ids": [], "type": "layers"}}
+            ' ${baseJson})
             manifestJson=$(jq -n "[{\"RepoTags\":[\"$imageName:$imageTag\"]}]")
 
             for layerTar in $(cat ./layer-list); do
