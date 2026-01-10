From: "bornav" <borna.vincek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a way to specify externalConfig using configPath option.
Date: Sat, 10 Jan 2026 10:21:00 +0000
Message-ID: <478687.patch.2d92464931ab@nixpkgs.nixlore.dev>
In-Reply-To: <478687@nixpkgs.nixlore.dev>
References: <478687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478687/commits/2d92464931ab9f32350272f38276a8352a2b1b22
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/headscale.nix  | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 4291eae7f4f8..3daafebb4046 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -33,6 +33,18 @@ in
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
 
       user = lib.mkOption {
@@ -581,7 +593,7 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = with cfg.settings; dns.magic_dns -> dns.base_domain != "";
+        assertion = cfg.configPath != null || (with cfg.settings; dns.magic_dns -> dns.base_domain != "");
         message = "dns.base_domain must be set when using MagicDNS";
       }
       (assertRemovedOption [ "settings" "acl_policy_path" ] "Use `policy.path` instead.")
@@ -646,7 +658,9 @@ in
           export HEADSCALE_DATABASE_POSTGRES_PASS="$(head -n1 ${lib.escapeShellArg cfg.settings.database.postgres.password_file})"
         ''}
 
-        exec ${lib.getExe cfg.package} serve --config ${configFile}
+        exec ${lib.getExe cfg.package} serve --config ${
+          if cfg.configPath != null then cfg.configPath else configFile
+        }
       '';
 
       serviceConfig =
