From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/aurral: add plugins option
Date: Sat, 21 Nov 2026 22:42:17 +0000
Message-ID: <591507.patch.253c560c8227@nixpkgs.nixlore.dev>
In-Reply-To: <591507@nixpkgs.nixlore.dev>
References: <591507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591507/commits/253c560c82275f0328ef189f6a3a58550e74810d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.2-Astra medium
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/misc/aurral.nix        | 39 ++++++++++++++++++-
 nixos/tests/aurral.nix                        | 26 ++++++++++++-
 3 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f9ccb60143ba..0265674e9588 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -263,6 +263,8 @@
   Before upgrading, run Aurral 2.13.0 against the existing data directory and wait for its database migrations to finish.
   On NixOS 26.05, use `services.aurral.package = pkgs.aurral_213;` after updating to a revision that provides `aurral_213`.
   If you use `AUTH_PASSWORD`, create an administrator account in the web interface before upgrading; Aurral 3 no longer reads `AUTH_USER` or `AUTH_PASSWORD`.
+  Aurral 3 uses the official Lidarr plugin to download albums through Lidarr.
+  To install it declaratively, set `services.aurral.plugins = [ pkgs.aurralPlugins.lidarr ];`.
   Read the [upstream upgrade notes](https://github.com/lklynet/aurral/releases/tag/v3.0.0) for other breaking changes.
 
 - `easytier` has been updated to 2.7.0 and is stricter about its configuration:
diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
index 1332c6a89ee4..49c08bc2536d 100644
--- a/nixos/modules/services/misc/aurral.nix
+++ b/nixos/modules/services/misc/aurral.nix
@@ -7,6 +7,7 @@
 let
   cfg = config.services.aurral;
   libraryFolder = cfg.environment.LIBRARY_FOLDER or (cfg.environment.DOWNLOAD_FOLDER or null);
+  pluginIdType = lib.types.strMatching "[a-z0-9][a-z0-9-]*";
 in
 {
   options = {
@@ -15,6 +16,26 @@ in
 
       package = lib.mkPackageOption pkgs "aurral" { };
 
+      plugins = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.addCheck lib.types.package (p: pluginIdType.check (p.pluginId or null))
+        );
+        default = [ ];
+        example = lib.literalExpression "with pkgs.aurralPlugins; [ lidarr metadata ]";
+        description = ''
+          Plugin packages to install alongside plugins from the web interface.
+          Enable plugins and configure their settings in Aurral. Update or remove
+          packaged plugins through this option. A packaged plugin takes precedence
+          over a web-installed copy with the same ID while it is listed here.
+          Removing a packaged plugin can leave an empty directory under
+          `plugins/` in the data directory. If Aurral reports a missing
+          manifest for that plugin, remove the empty directory with `rmdir`.
+
+          Each package must provide `passthru.pluginId` matching its manifest ID
+          and install `manifest.json` and `index.js` at the root of its output.
+        '';
+      };
+
       directories = lib.mkOption {
         type = lib.types.listOf lib.types.externalPath;
         default = [ ];
@@ -87,6 +108,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.allUnique (map (p: p.pluginId) cfg.plugins);
+        message = "services.aurral.plugins must contain at most one package per plugin ID.";
+      }
+    ];
+
     systemd.services.aurral = {
       description = "Aurral";
       after = [ "network.target" ];
@@ -123,7 +151,8 @@ in
         ++ lib.optionals config.services.resolved.enable [
           "/run/systemd/resolve/stub-resolv.conf"
           "/run/systemd/resolve/resolv.conf"
-        ];
+        ]
+        ++ map (p: "${p}:${cfg.dataDir}/plugins/${p.pluginId}") cfg.plugins;
         RestrictSUIDSGID = true;
         CapabilityBoundingSet = "";
         RestrictAddressFamilies = [
@@ -167,6 +196,14 @@ in
       };
     };
 
+    # Create the writable parent before systemd sets up the read-only mounts.
+    systemd.tmpfiles.settings."10-aurral-plugins" = lib.mkIf (cfg.plugins != [ ]) {
+      "${cfg.dataDir}/plugins".d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    };
+
     users.users = lib.mkIf (cfg.user == "aurral") {
       aurral = {
         isSystemUser = true;
diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
index d9495b15c7c0..80de301ccc41 100644
--- a/nixos/tests/aurral.nix
+++ b/nixos/tests/aurral.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "aurral";
   meta = with lib.maintainers; {
@@ -7,10 +7,11 @@
 
   nodes = {
     machine =
-      { ... }:
+      { pkgs, ... }:
       {
         services.aurral = {
           enable = true;
+          plugins = [ pkgs.aurralPlugins.lidarr ];
           environment = {
             LIBRARY_FOLDER = "/var/lib/aurral-music";
           };
@@ -19,11 +20,32 @@
   };
 
   testScript = ''
+    import json
+    import shlex
+
     start_all()
 
     machine.wait_for_unit("aurral.service")
     machine.wait_for_open_port(3001)
 
     machine.succeed('curl --fail http://localhost:3001/api/health')
+
+    with subtest("Packaged and user-installed plugins coexist"):
+        api = "http://localhost:3001/api"
+        credentials = json.dumps({"authUser": "admin", "authPassword": "test-password"})
+        account = machine.succeed(f"curl -fsS --json {shlex.quote(credentials)} {api}/onboarding/complete")
+        auth = f"Authorization: Bearer {json.loads(account)['token']}"
+        machine.succeed(
+            "runuser -u aurral -- cp -r --no-preserve=mode "
+            "${pkgs.aurralPlugins.setlists} /var/lib/aurral/plugins/setlists"
+        )
+        plugins = machine.succeed(f"curl -fsS -H '{auth}' {api}/plugins")
+        installed = {p["id"]: p for p in json.loads(plugins)["plugins"]}
+        assert installed["setlists"]["manifest"]["name"] == "Setlists"
+        lidarr = installed["lidarr"]
+        assert lidarr["manifest"]["name"] == "Lidarr"
+        assert not lidarr["enabled"]
+        machine.succeed(f"curl -fsS -X DELETE -H '{auth}' {api}/plugins/setlists")
+        machine.fail(f"curl -fsS -X DELETE -H '{auth}' {api}/plugins/lidarr")
   '';
 }
