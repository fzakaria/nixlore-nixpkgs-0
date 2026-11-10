From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-builder: enable nspawn tests
Date: Tue, 10 Nov 2026 01:20:51 +0000
Message-ID: <585832.patch.c39260b1c4ef@nixpkgs.nixlore.dev>
In-Reply-To: <585832@nixpkgs.nixlore.dev>
References: <585832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585832/commits/c39260b1c4ef11104300722e94241c543d283122
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/profiles/nix-builder.nix            | 12 ++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c8df287eb372..bb567a2919fb 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -635,6 +635,8 @@ The above example can be migrated via the following structured code block:
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. The guest boots on demand and powers off after 10 idle minutes, see `virtualisation.vz.idleTimeout`. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
 
+- `darwin.linux-builder` and `darwin.linux-builder-vz` now configure the guest Nix daemon to support NixOS tests using `systemd-nspawn` containers, including tests that share a network with QEMU VMs. The builders enable automatic UID allocation, the `auto-allocate-uids` and `cgroups` experimental features, and sandbox access to `/dev/net`. nix-darwin users must also add `"uid-range"` and `"devnet"` to `nix.linux-builder.supportedFeatures` so the host can schedule these tests on the builder.
+
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
   - Default settings can now be introspected at [](#opt-services.netbox.settings).
   - Environment files can now be passed at [](#opt-services.netbox.environmentFiles).
diff --git a/nixos/modules/profiles/nix-builder.nix b/nixos/modules/profiles/nix-builder.nix
index f5858b1fdd22..377ca093f460 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -138,6 +138,18 @@ in
       max-free = cfg.max-free;
 
       trusted-users = [ user ];
+
+      # enable nspawn nixos tests
+      auto-allocate-uids = true;
+      experimental-features = [
+        "auto-allocate-uids"
+        "cgroups"
+      ];
+      extra-system-features = [
+        "uid-range"
+        "devnet"
+      ];
+      extra-sandbox-paths = [ "/dev/net" ];
     };
 
     services = {
