From: "Kagura" <me@kagurach.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frp: allow pass config file path
Date: Thu, 28 Aug 2025 05:03:57 +0000
Message-ID: <437785.patch.281ff3aae5bf@nixpkgs.nixlore.dev>
In-Reply-To: <437785@nixpkgs.nixlore.dev>
References: <437785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437785/commits/281ff3aae5bf0a1cc899efd950463a7bf939d726
X-GitHub-Login: icewithcola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frp.nix | 31 ++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index da731dabf082..35f5dff08edb 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -7,7 +7,11 @@
 let
   cfg = config.services.frp;
   settingsFormat = pkgs.formats.toml { };
-  configFile = settingsFormat.generate "frp.toml" cfg.settings;
+  configFile =
+    if cfg.settingsFile != null then
+      cfg.settingsFile
+    else
+      settingsFormat.generate "frp.toml" cfg.settings;
   isClient = (cfg.role == "client");
   isServer = (cfg.role == "server");
 in
@@ -38,12 +42,26 @@ in
           Frp configuration, for configuration options
           see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_full_example.toml)
           or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_full_example.toml) on github.
+          This can not be set with `settingsFile` at the same time.
         '';
         example = {
           serverAddr = "x.x.x.x";
           serverPort = 7000;
         };
       };
+
+      settingsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          A file contains frp configuration. This option takes the path of a file.
+          The path is **unchecked** to keep pure.
+          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_full_example.toml)
+          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_full_example.toml) on github.
+          This can not be set with `settings` at the same time.
+        '';
+        example = "/run/configs/myconfig.toml";
+      };
     };
   };
 
@@ -53,6 +71,17 @@ in
       executableFile = if isClient then "frpc" else "frps";
     in
     lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = !(cfg.settingsFile != null && cfg.settings != { });
+          message = "Cannot set `settingsFile` when `settings` is set";
+        }
+        {
+          assertion = !(cfg.settingsFile == null && cfg.settings == { });
+          message = "One of `settingsFile` or `settings` must be set";
+        }
+      ];
+
       systemd.services = {
         frp = {
           wants = lib.optionals isClient [ "network-online.target" ];
