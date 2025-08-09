From: =?utf-8?q?Pawe=C5=82_Jasiak?= <pawel@jasiak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-collectd-exporter: add support for missing flags
Date: Sat, 09 Aug 2025 21:32:06 +0000
Message-ID: <432360.patch.6209c9cb9fe1@nixpkgs.nixlore.dev>
In-Reply-To: <432360@nixpkgs.nixlore.dev>
References: <432360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432360/commits/6209c9cb9fe13e2f2144ee355a80a25dba6348a2
X-GitHub-Login: pj1031999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix support for --collectd.auth-file, if option is present add flag to
  cmdline.
* Add support for --collectd.typesdb-file, if option is present add flag
  to cmdline.
---
 .../monitoring/prometheus/exporters/collectd.nix   | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
index b67ac32b443a..28a54642de0c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
@@ -29,6 +29,12 @@ in
         description = "File mapping user names to pre-shared keys (passwords).";
       };
 
+      typesdbFile = mkOption {
+        default = null;
+        type = types.nullOr types.path;
+        description = "Collectd types.db file for datasource names mapping.";
+      };
+
       port = mkOption {
         type = types.port;
         default = 25826;
@@ -84,9 +90,17 @@ in
   };
   serviceOpts =
     let
+      authFileArgs = optionalString (cfg.collectdBinary.authFile != null) ''
+        --collectd.auth-file ${escapeShellArg cfg.collectdBinary.authFile} \
+      '';
+      typesdbFileArgs = optionalString (cfg.collectdBinary.typesdbFile != null) ''
+        --collectd.typesdb-file ${escapeShellArg cfg.collectdBinary.typesdbFile} \
+      '';
       collectSettingsArgs = optionalString (cfg.collectdBinary.enable) ''
         --collectd.listen-address ${cfg.collectdBinary.listenAddress}:${toString cfg.collectdBinary.port} \
         --collectd.security-level ${cfg.collectdBinary.securityLevel} \
+        ${authFileArgs} \
+        ${typesdbFileArgs}
       '';
     in
     {
