From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ncr: init module
Date: Tue, 13 Oct 2026 04:49:21 +0000
Message-ID: <573488.patch.5d85f18fe122@nixpkgs.nixlore.dev>
In-Reply-To: <573488@nixpkgs.nixlore.dev>
References: <573488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573488/commits/5d85f18fe122c75ec2ad99e2fa9b3feba07d7e30
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  3 ++
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ncr.md                 | 15 ++++++++
 nixos/modules/programs/ncr.nix                | 36 +++++++++++++++++++
 5 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/programs/ncr.md
 create mode 100644 nixos/modules/programs/ncr.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 48bb89262e87..3b66022d51cf 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,7 @@
 {
+  "module-programs-ncr": [
+    "index.html#module-programs-ncr"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f9ccb60143ba..619c8655573c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -59,6 +59,8 @@
   Enable session startup with [programs.dux-files.systemd.enable](#opt-programs.dux-files.systemd.enable).
   Register its file-chooser portal with [programs.dux-files.portal.enable](#opt-programs.dux-files.portal.enable).
 
+- [NCR](https://github.com/greyxp1/ncr), an evaluation time and closure reporter for Nix configurations. Available as [programs.ncr](#opt-programs.ncr.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59dd740dd54c..b2b73a667496 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -287,6 +287,7 @@
   ./programs/nano.nix
   ./programs/nautilus-open-any-terminal.nix
   ./programs/nbd.nix
+  ./programs/ncr.nix
   ./programs/neovim.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
diff --git a/nixos/modules/programs/ncr.md b/nixos/modules/programs/ncr.md
new file mode 100644
index 000000000000..999211683d17
--- /dev/null
+++ b/nixos/modules/programs/ncr.md
@@ -0,0 +1,15 @@
+# NCR {#module-programs-ncr}
+
+Enable NCR and set its default flake:
+
+```nix
+{
+  programs.ncr = {
+    enable = true;
+    flake = "/home/user/nixconf";
+  };
+}
+```
+
+Run {command}`ncr` to report evaluation time and closure size for configurations
+matching the current system. Pass a flake path or URL to override the default.
diff --git a/nixos/modules/programs/ncr.nix b/nixos/modules/programs/ncr.nix
new file mode 100644
index 000000000000..5c6126b37f5f
--- /dev/null
+++ b/nixos/modules/programs/ncr.nix
@@ -0,0 +1,36 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.ncr;
+in
+{
+  options.programs.ncr = {
+    enable = lib.mkEnableOption "NCR, a Nix configuration closure reporter";
+
+    package = lib.mkPackageOption pkgs "ncr" { };
+
+    flake = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/home/user/nixconf";
+      description = ''
+        Default flake path or URL for NCR to report on.
+        Sets the `NCR_FLAKE` environment variable.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    environment.variables.NCR_FLAKE = lib.mkIf (cfg.flake != null) cfg.flake;
+  };
+
+  meta = {
+    doc = ./ncr.md;
+    maintainers = [ lib.maintainers.greyxp1 ];
+  };
+}
