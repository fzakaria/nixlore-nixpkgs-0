From: "fschn90" <79014934+fschn90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: introduce a service for prometheus-adguard-exporter
Date: Tue, 10 Feb 2026 16:02:31 +0000
Message-ID: <489129.patch.7e94f6e1e699@nixpkgs.nixlore.dev>
In-Reply-To: <489129@nixpkgs.nixlore.dev>
References: <489129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489129/commits/7e94f6e1e699c491a1382ba7b79e31ec376f5701
X-GitHub-Login: fschn90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/adguard.nix          | 69 +++++++++++++++++++
 3 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/adguard.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 040de458b015..69fc435dbd9a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -56,6 +56,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [Prometheus Adguard Exporter](https://github.com/henrywhitaker3/adguard-exporter), a Prometheus exporter for AdGuardHome metrics.
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 0e38fb27508f..513c396e9f0b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -48,6 +48,7 @@ let
   exporterOpts =
     (genAttrs
       [
+        "adguard"
         "apcupsd"
         "artifactory"
         "bind"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix
new file mode 100644
index 000000000000..d5fc8bde6cef
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix
@@ -0,0 +1,69 @@
+{ config
+, lib
+, pkgs
+, options
+, ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.adguard;
+  inherit (lib)
+    mkOption
+    types
+    mkRemovedOptionModule
+    ;
+in
+{
+  imports = [
+    (mkRemovedOptionModule [ "interval" ] "This option has been removed.")
+    {
+      options.warnings = options.warnings;
+      options.assertions = options.assertions;
+    }
+  ];
+
+  port = 9618;
+  extraOpts = {
+    servers = mkOption {
+      type = types.str;
+      default = "http://127.0.0.1";
+      example = "https://adguard.example.org";
+      description = ''
+        The servers you want the exporter to scrape. Must include the scheme http(s) and port if non-standard.
+      '';
+    };
+    users = mkOption {
+      type = types.str;
+      default = "";
+      example = "adguard";
+      description = ''
+        The username to connect to the adguard api with. Must be in the same order as servers if scraping multiple instances
+      '';
+    };
+    passwordFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/path/to/password-file";
+      description = ''
+        File containing the password for connecting to adguard home. Make sure that this file is readable by the exporter user.
+        The password to connect to the adguard api with. Must be in the same order as servers if scraping multiple instances.
+      '';
+    };
+  };
+  serviceOpts = {
+    script = ''
+      passwordfile="$CREDENTIALS_DIRECTORY/password-file"
+      export ADGUARD_PASSWORDS="$(cat "$passwordfile")"
+      exec ${pkgs.prometheus-adguard-exporter}/bin/adguard-exporter
+    '';
+    serviceConfig = {
+      LoadCredential = [
+        "password-file:${config.services.prometheus.exporters.adguard.passwordFile}"
+      ];
+      Environment = [
+        "ADGUARD_SERVERS=${cfg.servers}"
+        "ADGUARD_USERNAMES=${cfg.users}"
+      ];
+    };
+  };
+}
