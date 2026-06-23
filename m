From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/virtualisation: deprecate per-builder configFile options
Date: Tue, 23 Jun 2026 16:13:14 +0000
Message-ID: <534637.patch.8147b5a87591@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/8147b5a8759153bea2b1639ee5cbeff520345a0f
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md     | 2 +-
 nixos/modules/virtualisation/digital-ocean-image.nix  | 4 ++++
 nixos/modules/virtualisation/google-compute-image.nix | 4 ++++
 nixos/modules/virtualisation/linode-image.nix         | 4 ++++
 4 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index a43ba3fbb881..82c898886506 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -224,7 +224,7 @@
 
 - The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, `virtualisation.xen.store.package`.
 
-- The cloud image builders (Amazon EC2, Azure, Google Compute, DigitalOcean, Linode, OCI and OpenStack) now share a single `virtualisation.configFile` option to control the `/etc/nixos/configuration.nix` installed into generated images. The builder-specific options `virtualisation.googleComputeImage.configFile`, `virtualisation.digitalOceanImage.configFile` and `virtualisation.linodeImage.configFile` continue to work unchanged and take precedence when set.
+- The cloud image builders (Amazon EC2, Azure, Google Compute, DigitalOcean, Linode, OCI and OpenStack) now share a single `virtualisation.configFile` option to control the `/etc/nixos/configuration.nix` installed into generated images. The builder-specific options `virtualisation.googleComputeImage.configFile`, `virtualisation.digitalOceanImage.configFile` and `virtualisation.linodeImage.configFile` continue to work unchanged and take precedence when set, but are deprecated and will be removed in a future release; setting them emits a warning.
 
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
index c2b4b77f3c70..e31ab86a5cb0 100644
--- a/nixos/modules/virtualisation/digital-ocean-image.nix
+++ b/nixos/modules/virtualisation/digital-ocean-image.nix
@@ -75,6 +75,10 @@ in
           .${cfg.compressionMethod}
         )
       ];
+      warnings =
+        optional (cfg.configFile != null)
+          "The option `virtualisation.digitalOceanImage.configFile` is deprecated, use `virtualisation.configFile` instead.";
+
       virtualisation.configFile = mkMerge [
         (mkDefault config.virtualisation.digitalOcean.defaultConfigFile)
         (mkIf (cfg.configFile != null) cfg.configFile)
diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index fc99e64bb804..f6090ddfda9c 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -107,6 +107,10 @@ in
       fsType = "vfat";
     };
 
+    warnings =
+      optional (cfg.configFile != null)
+        "The option `virtualisation.googleComputeImage.configFile` is deprecated, use `virtualisation.configFile` instead.";
+
     virtualisation.configFile = lib.mkMerge [
       (lib.mkDefault defaultConfigFile)
       (lib.mkIf (cfg.configFile != null) cfg.configFile)
diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index 2e85dd7023f7..6d51758c2138 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -59,6 +59,10 @@ in
   };
 
   config = {
+    warnings =
+      optional (cfg.configFile != null)
+        "The option `virtualisation.linodeImage.configFile` is deprecated, use `virtualisation.configFile` instead.";
+
     virtualisation.configFile = mkMerge [
       (mkDefault defaultConfigFile)
       (mkIf (cfg.configFile != null) cfg.configFile)
