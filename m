From: "bornav" <borna.vincek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Headscale: adds a way to specify externalConfig using configPath option
Date: Sat, 10 Jan 2026 10:44:29 +0000
Message-ID: <478692.patch.e648ace7b211@nixpkgs.nixlore.dev>
In-Reply-To: <478692@nixpkgs.nixlore.dev>
References: <478692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478692/commits/e648ace7b2110ce4f5469c383b97bd5fb3394def
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/headscale.nix | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index fa52c6cdfecb..2defafb93df7 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -31,6 +31,18 @@ in
     services.headscale = {
       enable = lib.mkEnableOption "headscale, Open Source coordination server for Tailscale";
 
+      configPath = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        description = ''
+          Speficy path to the Config file, doing so will ignore most of the settings defined.
+          ::: {.note}
+          Example of the file can be found here: https://github.com/juanfont/headscale/blob/main/config-example.yaml
+          :::
+        '';
+        example = "/etc/headscale_config.yaml";
+        default = null;
+      };
+
       package = lib.mkPackageOption pkgs "headscale" { };
 
       configFile = lib.mkOption {
@@ -683,15 +695,19 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = with cfg.settings; dns.magic_dns -> dns.base_domain != "";
+        assertion = cfg.configPath != null || (with cfg.settings; dns.magic_dns -> dns.base_domain != "");
         message = "dns.base_domain must be set when using MagicDNS";
       }
       {
-        assertion = with cfg.settings; dns.override_local_dns -> dns.nameservers.global != [ ];
+        assertion =
+          cfg.configPath != null
+          || (with cfg.settings; dns.override_local_dns -> dns.nameservers.global != [ ]);
         message = "dns.nameservers.global must be set when overriding local DNS";
       }
       {
-        assertion = with cfg.settings; dns.extra_records_path == null || dns.extra_records == null;
+        assertion =
+          cfg.configPath != null
+          || (with cfg.settings; dns.extra_records_path == null || dns.extra_records == null);
         message = "dns.extra_records and dns.extra_records_path are mutually exclusive";
       }
       (assertRemovedOption [ "settings" "acl_policy_path" ] "Use `policy.path` instead.")
@@ -756,7 +772,9 @@ in
           export HEADSCALE_DATABASE_POSTGRES_PASS="$(head -n1 ${lib.escapeShellArg cfg.settings.database.postgres.password_file})"
         ''}
 
-        exec ${lib.getExe cfg.package} serve --config ${cfg.configFile}
+        exec ${lib.getExe cfg.package} serve --config ${
+          if cfg.configPath != null then cfg.configPath else cfg.configFile
+        }
       '';
 
       serviceConfig =
