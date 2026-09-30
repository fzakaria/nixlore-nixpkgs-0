From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/adguardhome: drop support for schema version <23
Date: Wed, 30 Sep 2026 00:17:58 +0000
Message-ID: <568438.patch.69181ea51eac@nixpkgs.nixlore.dev>
In-Reply-To: <568438@nixpkgs.nixlore.dev>
References: <568438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568438/commits/69181ea51eac2127a482b7ce34ad366e722d8a88
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/networking/adguardhome.nix       | 28 ++++++-------------
 nixos/tests/adguardhome.nix                   | 12 --------
 3 files changed, 11 insertions(+), 31 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c0c9169150de..355c44acb454 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -216,6 +216,8 @@
 
 - `ensure-printers.service` has been replaced with an `ExecStartPost` hook in `cups.service`. If you have made any manual modifications to this unit, you should move the modifications to `cups.service` instead.
 
+- `services.adguardhome` no longer supports `settings.schema_version` values below 23.
+
 - The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
   Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
 
diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 902a4f735b70..51b501f186d7 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -18,21 +18,15 @@ let
     ++ cfg.extraArgs
   );
 
+  minimumSchemaVersion = 23;
+
   settings =
     if (cfg.settings != null) then
-      lib.recursiveUpdate cfg.settings (
-        if cfg.settings.schema_version < 23 then
-          {
-            bind_host = cfg.host;
-            bind_port = cfg.port;
-          }
-        else
-          {
-            http = (cfg.settings.http or { }) // {
-              address = "${cfg.host}:${toString cfg.port}";
-            };
-          }
-      )
+      lib.recursiveUpdate cfg.settings {
+        http = (cfg.settings.http or { }) // {
+          address = "${cfg.host}:${toString cfg.port}";
+        };
+      }
     else
       null;
 
@@ -146,12 +140,8 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.settings != null -> !(lib.hasAttrByPath [ "bind_host" ] cfg.settings);
-        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.host'";
-      }
-      {
-        assertion = cfg.settings != null -> !(lib.hasAttrByPath [ "bind_port" ] cfg.settings);
-        message = "AdGuard option `settings.bind_port' has been superseded by `services.adguardhome.port'";
+        assertion = cfg.settings != null -> cfg.settings.schema_version >= minimumSchemaVersion;
+        message = "AdGuard option `settings.schema_version' must be at least ${toString minimumSchemaVersion}";
       }
       {
         assertion =
diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index ab115e5db564..e5249c2fafbf 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -14,14 +14,6 @@
       };
     };
 
-    schemaVersionBefore23 = {
-      services.adguardhome = {
-        enable = true;
-
-        settings.schema_version = 20;
-      };
-    };
-
     syslogConf = {
       services.adguardhome = {
         enable = true;
@@ -131,10 +123,6 @@
       emptyConf.wait_for_unit("adguardhome.service")
       emptyConf.wait_for_open_port(3000)
 
-    with subtest("Default schema_version 23 config test"):
-      schemaVersionBefore23.wait_for_unit("adguardhome.service")
-      schemaVersionBefore23.wait_for_open_port(3000)
-
     with subtest("Logging to syslog test"):
       # AdGuard is expected to fail when it cannot connect to syslog
       # hence its sufficient to look whether the service starts at all
