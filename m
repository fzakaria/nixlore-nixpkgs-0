From: "Marco Cadetg" <cadetg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rustnet: init
Date: Thu, 07 May 2026 10:09:18 +0000
Message-ID: <517620.patch.523f2fe448cc@nixpkgs.nixlore.dev>
In-Reply-To: <517620@nixpkgs.nixlore.dev>
References: <517620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517620/commits/523f2fe448cc0ed6ad6b9c56034717afc81f0e92
X-GitHub-Login: domcyrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module that enables rustnet system-wide and configures a
security.wrappers entry granting cap_net_raw, cap_bpf, and cap_perfmon.
This lets users run rustnet without sudo, matching the setcap-based
setup recommended for other Linux distributions.

The wrapper requests only the minimum capabilities documented by
upstream: read-only packet capture (cap_net_raw) plus eBPF process
tracking (cap_bpf, cap_perfmon). cap_net_admin is intentionally not
granted, since rustnet captures non-promiscuously.
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/rustnet.nix            | 43 +++++++++++++++++++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/programs/rustnet.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c2a9f0ec139e..fc31fd4ec593 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -83,6 +83,8 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [`programs.rustnet.enable`](#opt-programs.rustnet.enable) installs [RustNet](https://github.com/domcyrus/rustnet) and lets all local users capture network traffic and monitor connections by process without sudo.
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 83614f2bc31c..25686800f8f3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -326,6 +326,7 @@
   ./programs/rog-control-center.nix
   ./programs/rush.nix
   ./programs/rust-motd.nix
+  ./programs/rustnet.nix
   ./programs/ryzen-monitor-ng.nix
   ./programs/schroot.nix
   ./programs/screen.nix
diff --git a/nixos/modules/programs/rustnet.nix b/nixos/modules/programs/rustnet.nix
new file mode 100644
index 000000000000..6e0f2885329a
--- /dev/null
+++ b/nixos/modules/programs/rustnet.nix
@@ -0,0 +1,43 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.rustnet;
+
+in
+{
+  options = {
+    programs.rustnet = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to add rustnet to the global environment and configure a
+          setcap wrapper for it. The wrapper grants the capabilities
+          required for read-only packet capture (`cap_net_raw`) and for
+          eBPF-enhanced process tracking (`cap_bpf`, `cap_perfmon`),
+          allowing any user to run rustnet without sudo.
+        '';
+      };
+
+      package = lib.mkPackageOption pkgs "rustnet" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers.rustnet = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_net_raw,cap_bpf,cap_perfmon+eip";
+      source = lib.getExe cfg.package;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ dvaerum ];
+}
