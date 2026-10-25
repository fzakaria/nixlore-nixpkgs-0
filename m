From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rancher: fix image-upgrade test for RKE2
Date: Sun, 25 Oct 2026 18:47:09 +0000
Message-ID: <578936.patch.cd9a0b34c615@nixpkgs.nixlore.dev>
In-Reply-To: <578936@nixpkgs.nixlore.dev>
References: <578936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578936/commits/cd9a0b34c615bb70410169b82b8acf1606a17d6e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was broken for RKE2, it works now for both, k3s and RKE2.
---
 nixos/tests/rancher/image-upgrade.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/rancher/image-upgrade.nix b/nixos/tests/rancher/image-upgrade.nix
index cc1cfbba8746..57479da54877 100644
--- a/nixos/tests/rancher/image-upgrade.nix
+++ b/nixos/tests/rancher/image-upgrade.nix
@@ -14,13 +14,6 @@
   ...
 }:
 let
-  containerdSocket =
-    {
-      k3s = "/run/k3s/containerd/containerd.sock";
-      rke2 = "/run/rke2/containerd/containerd.sock";
-    }
-    .${rancherDistro};
-
   # Build a Docker image with a fixed name but an auto-generated tag based on
   # the derivation hash. Two derivations with different contents produce
   # different tags, so the cluster treats them as distinct images.
@@ -49,8 +42,6 @@ in
   nodes.machine =
     { pkgs, ... }:
     {
-      imports = [ ../../modules/profiles/base.nix ];
-
       environment.systemPackages = with pkgs; [
         kubectl
         cri-tools
@@ -63,12 +54,7 @@ in
         enable = true;
         role = "server";
         package = rancherPackage;
-        disable =
-          {
-            k3s = lib.remove "traefik" disabledComponents;
-            rke2 = lib.remove "rke2-ingress-nginx" disabledComponents;
-          }
-          .${rancherDistro};
+        disable = disabledComponents;
         images =
           coreImages ++ lib.optional (rancherDistro == "k3s") rancherPackage.airgap-images ++ [ testImageV1 ];
       };
@@ -89,7 +75,7 @@ in
     };
 
   testScript =
-    { nodes, ... }:
+    { nodes, ... }: # python
     ''
       def switch_to_v2():
           toplevel = "${nodes.machine.system.build.toplevel}"
@@ -98,8 +84,8 @@ in
       machine.wait_for_unit("${serviceName}")
 
       with subtest("v1 image is imported and runs"):
-          machine.wait_until_succeeds("crictl -r ${containerdSocket} img | grep 'test\\.local/test'")
-          machine.wait_until_succeeds("kubectl get sa default")
+          machine.wait_until_succeeds("crictl -r /run/k3s/containerd/containerd.sock img | grep 'test\\.local/test'")
+          machine.wait_until_succeeds("kubectl get serviceaccount default")
           machine.succeed("kubectl create job test-job --image=${testImageV1.imageName}:${testImageV1.imageTag}")
           machine.wait_until_succeeds("kubectl wait --for=condition=complete job/test-job --timeout=180s")
           v1_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=test-job --tail=-1").rstrip()
