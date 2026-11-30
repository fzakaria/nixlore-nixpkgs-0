From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/w3m: init
Date: Mon, 30 Nov 2026 09:59:28 +0000
Message-ID: <595488.patch.0b92d48bbe50@nixpkgs.nixlore.dev>
In-Reply-To: <595488@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488/commits/0b92d48bbe5073ce97b38d3c922509d36967e02f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/w3m.nix                | 54 +++++++++++++++++++
 3 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/programs/w3m.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..fde9314bf7ff 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [w3m](https://git.sr.ht/~rkta/w3m), a text-mode web browser. Available as [programs.w3m](#opt-programs.w3m.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a1b6b75b83c3..df8d1a88f6ba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -368,6 +368,7 @@
   ./programs/vivid.nix
   ./programs/vlc.nix
   ./programs/vscode.nix
+  ./programs/w3m.nix
   ./programs/wavemon.nix
   ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
diff --git a/nixos/modules/programs/w3m.nix b/nixos/modules/programs/w3m.nix
new file mode 100644
index 000000000000..058544d2a14a
--- /dev/null
+++ b/nixos/modules/programs/w3m.nix
@@ -0,0 +1,54 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.w3m;
+
+  settingsFormat = pkgs.formats.keyValue {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString =
+        value:
+        if lib.isBool value then
+          if value then "1" else "0"
+        else
+          lib.generators.mkValueStringDefault { } value;
+    } " ";
+  };
+in
+{
+  options.programs.w3m = {
+    enable = lib.mkEnableOption "w3m terminal web browser";
+
+    package = lib.mkPackageOption pkgs "w3m" { };
+
+    settings = lib.mkOption {
+      inherit (settingsFormat) type;
+      default = { };
+      description = ''
+        w3m options written to {file}`/etc/w3m/config`.
+        See {command}`w3m -show-option` for available option names.
+      '';
+      example = {
+        tabstop = 4;
+        color = true;
+        use_mouse = true;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      etc = lib.mkIf (cfg.settings != { }) {
+        "w3m/config".source = settingsFormat.generate "w3m-config" cfg.settings;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ toastal ];
+}
