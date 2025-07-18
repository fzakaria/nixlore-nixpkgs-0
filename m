From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jellystat: init
Date: Fri, 18 Jul 2025 03:33:53 +0000
Message-ID: <426270.patch.a61a6552e279@nixpkgs.nixlore.dev>
In-Reply-To: <426270@nixpkgs.nixlore.dev>
References: <426270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426270/commits/a61a6552e2796df367462ff3a2e4ccd30946a585
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/jellystat.nix     | 100 ++++++++++++++++++
 .../je/jellystat/js-port-env-var.patch        |  13 +++
 pkgs/by-name/je/jellystat/js-port.patch       |  13 ---
 pkgs/by-name/je/jellystat/package.nix         |   3 +-
 6 files changed, 118 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/services/misc/jellystat.nix
 create mode 100644 pkgs/by-name/je/jellystat/js-port-env-var.patch
 delete mode 100644 pkgs/by-name/je/jellystat/js-port.patch

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 22b85b110223..39621473b11d 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -38,6 +38,8 @@
 
 - [Dawarich](https://dawarich.app/), a self-hostable location history tracker. Available as [services.dawarich](#opt-services.dawarich.enable).
 
+- [jellystat](https://github.com/CyferShepard/Jellystat), a free and open source statistics app for Jellyfin. Available as [services.jellystat](#opt-services.jellystat.enable)
+
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1bf89a1c1f67..89d5a325834d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -874,6 +874,7 @@
   ./services/misc/jackett.nix
   ./services/misc/jellyfin.nix
   ./services/misc/jellyseerr.nix
+  ./services/misc/jellystat.nix
   ./services/misc/klipper.nix
   ./services/misc/languagetool.nix
   ./services/misc/leaps.nix
diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
new file mode 100644
index 000000000000..e7190419f40e
--- /dev/null
+++ b/nixos/modules/services/misc/jellystat.nix
@@ -0,0 +1,100 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.jellystat;
+in
+{
+  meta.maintainers = [ lib.maintainers.kashw2 ];
+
+  options.services.jellystat = {
+    enable = lib.mkEnableOption "Jellystat, a free and open source Statistics App for Jellyfin";
+
+    package = lib.mkPackageOption pkgs "jellystat" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open port in the firewall for the Jellystat web interface.";
+    };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "The listen address the server should serve from.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "The port the Jellystat UI should run on.";
+    };
+
+    postgresUser = lib.mkOption {
+      type = lib.types.str;
+      default = "postgres";
+      description = "The Postgresql username.";
+    };
+
+    postgresPassword = lib.mkOption {
+      type = lib.types.str;
+      description = "The Postgresql password.";
+    };
+
+    postgresAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "The Postgresql instance address";
+    };
+
+    postgresPort = lib.mkOption {
+      type = lib.types.port;
+      default = 5432;
+      description = "The Postgresql instance port.";
+    };
+
+    postgresDatabase = lib.mkOption {
+      type = lib.types.str;
+      default = "postgres";
+      description = "The Postgresql database name.";
+    };
+
+    jwtSecretFilePath = lib.mkOption {
+      type = lib.types.path;
+      description = "The path to the JWT to be used during authentication.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.jellystat = {
+      description = "Jellystat, a free and open source Statistics App for Jellyfin";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        POSTGRES_USER = cfg.postgresUser;
+        POSTGRES_PASSWORD = cfg.postgresPassword;
+        POSTGRES_IP = cfg.postgresAddress;
+        POSTGRES_PORT = toString cfg.postgresPort;
+        POSTGRES_DB = cfg.postgresDatabase;
+        JS_PORT = toString cfg.port;
+        JS_LISTEN_IP = cfg.listenAddress;
+      };
+      preStart =
+        lib.optionalString cfg.jwtSecretFile != null ''
+          export JWT_SECRET="$(cat "$CREDENTIALS_DIRECTORY/jellystat-jwt-secret"}")
+        '';
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${pkgs.nodejs}/bin/node ${cfg.package}/backend/server.js";
+        LoadCredential = "jellystat-jwt-secret:${cfg.jwtSecretFilePath}";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/pkgs/by-name/je/jellystat/js-port-env-var.patch b/pkgs/by-name/je/jellystat/js-port-env-var.patch
new file mode 100644
index 000000000000..1239cf23eb99
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/js-port-env-var.patch
@@ -0,0 +1,13 @@
+diff --git a/backend/server.js b/backend/server.js
+index 8d4b82a..72bb5db 100644
+--- a/backend/server.js
++++ b/backend/server.js
+@@ -52,7 +52,7 @@ const ensureSlashes = (url) => {
+   return url;
+ };
+ 
+-const PORT = 3000;
++const PORT = process.env.JS_PORT || 3000;
+ const LISTEN_IP = process.env.JS_LISTEN_IP || "0.0.0.0";
+ const JWT_SECRET = process.env.JWT_SECRET;
+ const BASE_NAME = process.env.JS_BASE_URL ? ensureSlashes(process.env.JS_BASE_URL) : "";
\ No newline at end of file
diff --git a/pkgs/by-name/je/jellystat/js-port.patch b/pkgs/by-name/je/jellystat/js-port.patch
deleted file mode 100644
index 1239cf23eb99..000000000000
--- a/pkgs/by-name/je/jellystat/js-port.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/backend/server.js b/backend/server.js
-index 8d4b82a..72bb5db 100644
---- a/backend/server.js
-+++ b/backend/server.js
-@@ -52,7 +52,7 @@ const ensureSlashes = (url) => {
-   return url;
- };
- 
--const PORT = 3000;
-+const PORT = process.env.JS_PORT || 3000;
- const LISTEN_IP = process.env.JS_LISTEN_IP || "0.0.0.0";
- const JWT_SECRET = process.env.JWT_SECRET;
- const BASE_NAME = process.env.JS_BASE_URL ? ensureSlashes(process.env.JS_BASE_URL) : "";
\ No newline at end of file
diff --git a/pkgs/by-name/je/jellystat/package.nix b/pkgs/by-name/je/jellystat/package.nix
index d0a88302fb64..3701a274b0ff 100644
--- a/pkgs/by-name/je/jellystat/package.nix
+++ b/pkgs/by-name/je/jellystat/package.nix
@@ -19,7 +19,8 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-kUg0zGnajvol4nIjp28vMWAFuVPkR5E2x9uThvB7bmg=";
 
   # If https://github.com/CyferShepard/Jellystat/pull/346 is ever merged, this can be removed
-  patches = [ ./js-port.patch ];
+  # Required for the ability to configure a port in the systemd-service / nixos module
+  patches = [ ./js-port-env-var.patch ];
 
   preInstall = ''
     mkdir $out
