From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Fri, 15 May 2026 12:58:45 +0000
Message-ID: <520433.patch.82fabd9beb55@nixpkgs.nixlore.dev>
In-Reply-To: <520433@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433/commits/82fabd9beb554d26752f237a12875ceb046a5095
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manifests are now managed declaratively through a linkFarm in the Nix store:
- Static symlink: manifests/nixos → linkFarm in Nix store
- k3s/rke2 scan subdirectories recursively, pick up changes within 15s

When manifests are removed from the config, the linkFarm derivation
changes, the activation script updates the symlink, and the stale files
disappear naturally — no dangling symlinks.

@moduon MT-14138
Co-authored-by: rorosen <76747196+rorosen@users.noreply.github.com>
Assisted-by: OpenCode + DeepSeek v4 + GLM 5.3 Flash
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/cluster/rancher/default.nix      | 23 +++++++++-----
 nixos/tests/rancher/auto-deploy.nix           | 30 +++++++++++++------
 3 files changed, 38 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c86b1d24e337..d8f442ac5267 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -388,3 +388,5 @@
 
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
   If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
+
+- The k3s and rke2 modules now manage manifests declaratively through a linkFarm in the Nix store, so that removing manifests from the NixOS configuration also cleans them up from the filesystem. Old symlinks in `/var/lib/rancher/${distro}/server/manifests/` must be removed manually after upgrading.
diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index 7f1bc200118d..67f748c3ea77 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -842,13 +842,6 @@ let
           let
             # Merge manifest with manifests generated from auto deploying charts, keep only enabled manifests
             enabledManifests = lib.filterAttrs (_: v: v.enable) (cfg.autoDeployCharts // cfg.manifests);
-            # Make a systemd-tmpfiles rule for a manifest
-            mkManifestRule = manifest: {
-              name = "${manifestDir}/${manifest.target}";
-              value = {
-                "L+".argument = "${manifest.source}";
-              };
-            };
             # Build a single store directory containing symlinks to all
             # container images declared in the NixOS configuration. The
             # directory's store path changes whenever any image changes, so
@@ -881,7 +874,21 @@ let
               };
             };
           in
-          (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests)
+          {
+            # Static symlink from k3s/rke2 manifest dir to a linkFarm in the store.
+            # k3s/rke2 scan subdirectories recursively (filepath.Walk),
+            # so files under nixos/ are picked up. When manifests are removed
+            # from config, the linkFarm derivation changes, tmpfiles updates
+            # the symlink, and the stale files disappear.
+            "${manifestDir}/nixos" = {
+              "L+".argument = "${pkgs.linkFarm "${name}-manifests" (
+                lib.mapAttrsToList (_: v: {
+                  name = v.target;
+                  path = v.source;
+                }) enabledManifests
+              )}";
+            };
+          }
           // (lib.optionalAttrs (cfg.images != [ ]) {
             "${imageDir}/nixos" = {
               "L+".argument = "${agentImagesDir}";
diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
index cbf81ab134cb..32e575067e0d 100644
--- a/nixos/tests/rancher/auto-deploy.nix
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -107,7 +107,7 @@ in
   interactive.sshBackdoor.enable = true;
 
   nodes.machine =
-    { pkgs, ... }:
+    { lib, pkgs, ... }:
     {
       environment.systemPackages = with pkgs; [
         kubectl
@@ -218,6 +218,10 @@ in
           };
         };
       };
+
+      specialisation.removed-manifests.configuration = {
+        services.${rancherDistro}.manifests = lib.mkForce { };
+      };
     };
 
   testScript = # python
@@ -227,19 +231,20 @@ in
       machine.wait_for_unit("${serviceName}")
 
       with subtest("Generation of manifest files"):
-        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/manifest-absent.${manifestFormat}")
-        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/foo-namespace.${manifestFormat}")
-        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/manifest-hello.${manifestFormat}")
+        machine.succeed("test -L /var/lib/rancher/${rancherDistro}/server/manifests/nixos")
+        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/manifest-absent.${manifestFormat}")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/foo-namespace.${manifestFormat}")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/manifest-hello.${manifestFormat}")
 
       with subtest("Generation of chart manifest files"):
-        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/chart-disabled.${manifestFormat}")
-        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/chart-hello.${manifestFormat}")
-        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/chart-values-file.${manifestFormat}")
-        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/chart-advanced.${manifestFormat}")
+        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/chart-disabled.${manifestFormat}")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/chart-hello.${manifestFormat}")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/chart-values-file.${manifestFormat}")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/chart-advanced.${manifestFormat}")
 
       with subtest("Timeout of advanced chart"):
         # select only the first item in advanced.yaml
-        advancedManifest = json.loads(machine.succeed("yq -o json '.items[0]' /var/lib/rancher/${rancherDistro}/server/manifests/chart-advanced.${manifestFormat}"))
+        advancedManifest = json.loads(machine.succeed("yq -o json '.items[0]' /var/lib/rancher/${rancherDistro}/server/manifests/nixos/chart-advanced.${manifestFormat}"))
         t.assertEqual(advancedManifest["spec"]["timeout"], "69s", "unexpected value for spec.timeout")
 
       with subtest("Container image import"):
@@ -289,6 +294,13 @@ in
           }
           .${rancherDistro}
         }
+
+      with subtest("After removing manifests from config, old files are cleaned up"):
+        machine.succeed("/run/current-system/specialisation/removed-manifests/bin/switch-to-configuration test >&2")
+        machine.succeed("test -L /var/lib/rancher/${rancherDistro}/server/manifests/nixos")
+        machine.succeed("readlink -f /var/lib/rancher/${rancherDistro}/server/manifests/nixos | grep -q /nix/store")
+        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/foo-namespace.${manifestFormat}")
+        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/nixos/manifest-hello.${manifestFormat}")
     '';
 
   meta.maintainers = lib.teams.k3s.members ++ pkgs.rke2.meta.maintainers;
