From: "George Lubaretsi" <george@lubaretsi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/azure-image: copy the channel only when nix.channel.enable
Date: Fri, 06 Nov 2026 09:38:26 +0000
Message-ID: <583947.patch.18d2d0d0cce2@nixpkgs.nixlore.dev>
In-Reply-To: <583947@nixpkgs.nixlore.dev>
References: <583947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583947/commits/18d2d0d0cce23e7fa9fdb51c8bb1eb01f5bf682d
X-GitHub-Login: georgelubaretsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make-disk-image copies the Nixpkgs channel into an image by default. The Azure image did so even on machines that turn nix-channel off, which makes the image larger and every evaluation copy the whole Nixpkgs tree into the store. Follow nix.channel.enable instead, as the incus image follows system.installer.channel.enable. The default is unchanged.
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/virtualisation/azure-image.nix      | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8c05099cd3f1..09123241e31a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -541,6 +541,8 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
+- The Azure image (`system.build.azureImage`) now copies the Nixpkgs channel into the image only when [](#opt-nix.channel.enable) is set, as `virtualisation.qemu` images already skip it. Machines that disable `nix-channel` get a smaller image and a faster evaluation.
+
 - `services.cassandra` now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
 
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index c3580274b4a6..8cf1df441160 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -99,6 +99,8 @@ in
         ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
       '';
       configFile = ./azure-config-user.nix;
+      # The image carries a nixpkgs channel only if the machine uses channels.
+      copyChannel = config.nix.channel.enable;
 
       bootSize = "${toString cfg.bootSize}M";
       partitionTableType = if (cfg.vmGeneration == "v2") then "efi" else "legacy";
