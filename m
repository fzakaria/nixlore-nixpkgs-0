From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody-filer: drop
Date: Thu, 03 Sep 2026 06:28:31 +0000
Message-ID: <559387.patch.9d9c3c655553@nixpkgs.nixlore.dev>
In-Reply-To: <559387@nixpkgs.nixlore.dev>
References: <559387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559387/commits/9d9c3c65555396146c9e3baeab52e3fe58d18177
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream discontinued it: https://github.com/ThomasLeister/prosody-filer/commit/bd3c2fe1fbd81758503ac3faeba68ba13308ca38
---
 .../manual/release-notes/rl-2205.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 .../services/web-apps/prosody-filer.nix       | 98 -------------------
 pkgs/by-name/pr/prosody-filer/package.nix     | 30 ------
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 5 insertions(+), 130 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/prosody-filer.nix
 delete mode 100644 pkgs/by-name/pr/prosody-filer/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 38f503570105..2f156b38d339 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -135,7 +135,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [prometheus-pve-exporter](https://github.com/prometheus-pve/prometheus-pve-exporter), a tool that exposes information from the Proxmox VE API for use by Prometheus. Available as [services.prometheus.exporters.pve](#opt-services.prometheus.exporters.pve.enable).
 
-- [prosody-filer](https://github.com/ThomasLeister/prosody-filer), a server for handling XMPP HTTP Upload requests. Available at [services.prosody-filer](#opt-services.prosody-filer.enable).
+- [prosody-filer](https://github.com/ThomasLeister/prosody-filer), a server for handling XMPP HTTP Upload requests. Available at `services.prosody-filer`.
 
 - [Public Inbox](https://public-inbox.org), an "archives first" approach to mailing lists. Available as [services.public-inbox](#opt-services.public-inbox.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6c3e69b0955..78c024f5fc94 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1823,7 +1823,6 @@
   ./services/web-apps/pretalx.nix
   ./services/web-apps/pretix.nix
   ./services/web-apps/privatebin.nix
-  ./services/web-apps/prosody-filer.nix
   ./services/web-apps/readeck.nix
   ./services/web-apps/remark42.nix
   ./services/web-apps/reposilite.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index b382b9ee717c..3f858ba59dcd 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -332,6 +332,9 @@ in
     (mkRemovedOptionModule [ "services" "prey" ] ''
       prey-bash-client is deprecated upstream
     '')
+    (mkRemovedOptionModule [ "services" "prosody-filer" ] ''
+      The Prosody Filer package and module have been removed because the project was discontinued upstream. Use Prosody's built-in `services.prosody.httpFileShare` support or Rusty Filer instead.
+    '')
     (mkRemovedOptionModule [
       "services"
       "quagga"
diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
deleted file mode 100644
index 93bc37a5be54..000000000000
--- a/nixos/modules/services/web-apps/prosody-filer.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-let
-
-  cfg = config.services.prosody-filer;
-
-  settingsFormat = pkgs.formats.toml { };
-  configFile = settingsFormat.generate "prosody-filer.toml" cfg.settings;
-in
-{
-
-  options = {
-    services.prosody-filer = {
-      enable = mkEnableOption "Prosody Filer XMPP upload file server";
-
-      settings = mkOption {
-        description = ''
-          Configuration for Prosody Filer.
-          Refer to <https://github.com/ThomasLeister/prosody-filer#configure-prosody-filer> for details on supported values.
-        '';
-
-        type = settingsFormat.type;
-
-        example = {
-          secret = "mysecret";
-          storeDir = "/srv/http/nginx/prosody-upload";
-        };
-
-        defaultText = literalExpression ''
-          {
-            listenport = mkDefault "127.0.0.1:5050";
-            uploadSubDir = mkDefault "upload/";
-          }
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.prosody-filer.settings = {
-      listenport = mkDefault "127.0.0.1:5050";
-      uploadSubDir = mkDefault "upload/";
-    };
-
-    users.users.prosody-filer = {
-      group = "prosody-filer";
-      isSystemUser = true;
-    };
-
-    users.groups.prosody-filer = { };
-
-    systemd.services.prosody-filer = {
-      description = "Prosody file upload server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        User = "prosody-filer";
-        Group = "prosody-filer";
-        ExecStart = "${pkgs.prosody-filer}/bin/prosody-filer -config ${configFile}";
-        Restart = "on-failure";
-        CapabilityBoundingSet = "";
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateMounts = true;
-        ProtectHome = true;
-        ProtectClock = true;
-        ProtectProc = "noaccess";
-        ProcSubset = "pid";
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        ProtectHostname = true;
-        RestrictSUIDSGID = true;
-        RestrictRealtime = true;
-        RestrictNamespaces = true;
-        LockPersonality = true;
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-        ];
-      };
-    };
-  };
-}
diff --git a/pkgs/by-name/pr/prosody-filer/package.nix b/pkgs/by-name/pr/prosody-filer/package.nix
deleted file mode 100644
index b50dab453604..000000000000
--- a/pkgs/by-name/pr/prosody-filer/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "prosody-filer";
-  version = "unstable-2021-05-24";
-
-  src = fetchFromGitHub {
-    owner = "ThomasLeister";
-    repo = "prosody-filer";
-    rev = "c65edd199b47dc505366c85b3702230fda797cd6";
-    hash = "sha256-HrCJjsa3cYK1g7ylkDiCikgxJzbuGg1/5Zz4R12520A=";
-  };
-
-  vendorHash = "sha256-bbkCxS0UU8PIg/Xjo2X1Mia3WHjtBxYGmwj1c/ScVxc=";
-
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/ThomasLeister/prosody-filer";
-    maintainers = [ ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    description = "Simple file server for handling XMPP http_upload requests";
-    mainProgram = "prosody-filer";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..ff1ba486cd48 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2072,6 +2072,7 @@ mapAliases {
   prometheus-dmarc-exporter = throw "'prometheus-dmarc-exporter' has been renamed to/replaced by 'dmarc-metrics-exporter'"; # Converted to throw 2025-10-27
   prometheus-dovecot-exporter = throw "'prometheus-dovecot-exporter' has been renamed to/replaced by 'dovecot_exporter'"; # Converted to throw 2025-10-27
   promtail = throw "promtail has been removed, as it reached its end of life. Consider migrating to 'grafana-alloy' or 'fluent-bit'"; # Added 2026-03-30
+  prosody-filer = throw "'prosody-filer' has been removed because it was discontinued upstream. Use Prosody's built-in 'services.prosody.httpFileShare' support or Rusty Filer instead."; # Added 2026-09-02
   protobuf3_21 = throw "'protobuf3_21' has been renamed to/replaced by 'protobuf_21'"; # Converted to throw 2025-10-27
   protobuf3_24 = throw "'protobuf_24' has been removed from nixpkgs. Consider using a more recent version of the protobuf library"; # Added 2025-07-14
   protobuf_24 = throw "'protobuf_24' has been removed from nixpkgs. Consider using a more recent version of the protobuf library"; # Added 2025-07-14
