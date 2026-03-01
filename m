From: "SZanko" <szanko_dev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/probe-rs-tools: init module
Date: Sun, 01 Mar 2026 02:23:47 +0000
Message-ID: <495396.patch.616c22760fcb@nixpkgs.nixlore.dev>
In-Reply-To: <495396@nixpkgs.nixlore.dev>
References: <495396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495396/commits/616c22760fcb1d37253bc27c3e08aa94dc4c8493
X-GitHub-Login: SZanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/programs/probe-rs-tools.nix | 25 +++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/programs/probe-rs-tools.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fde4180a04a6..05c27acd7054 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -294,6 +294,7 @@
   ./programs/plotinus.nix
   ./programs/pmount.nix
   ./programs/pqos-wrapper.nix
+  ./programs/probe-rs-tools.nix
   ./programs/projecteur.nix
   ./programs/proxychains.nix
   ./programs/pulseview.nix
diff --git a/nixos/modules/programs/probe-rs-tools.nix b/nixos/modules/programs/probe-rs-tools.nix
new file mode 100644
index 000000000000..38caba236bb0
--- /dev/null
+++ b/nixos/modules/programs/probe-rs-tools.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.probe-rs-tools;
+in
+{
+  options = {
+    programs.probe-rs-tools = {
+      enable = lib.mkEnableOption "probe-rs-tools with udev rules applied";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.probe-rs-tools ];
+    services.udev.packages = [ pkgs.probe-rs-tools ];
+
+    users.groups.plugdev = { };
+  };
+
+  meta.maintainers = pkgs.probe-rs-tools.meta.maintainers;
+}
