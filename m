From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Tue, 27 Oct 2026 06:25:55 +0000
Message-ID: <579553.patch.eb9e0b1e2f9e@nixpkgs.nixlore.dev>
In-Reply-To: <579553@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553/commits/eb9e0b1e2f9e190f803896b27020f95d63efc950
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit had no Restart=, so a crashed ntfy stayed down until someone
noticed, and the notifications it exists to deliver went with it.

It also always kept CAP_NET_BIND_SERVICE (ambient and in the bounding
set), while the module's default listens on port 2586, as does the
nginx setup. Grant it only when listen-http, listen-https or
smtp-server-listen has a port below 1024. An address whose port can't
be parsed keeps the capability, so no existing setup loses it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/ntfy-sh.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 1ab23923ff84..11e8601c47f1 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -99,6 +99,23 @@ in
   config =
     let
       configuration = settingsFormat.generate "server.yml" cfg.settings;
+
+      # ntfy needs CAP_NET_BIND_SERVICE only to listen on a port below 1024.
+      # Keep it for an address whose port doesn't parse.
+      listenAddresses = lib.filter (address: address != null && address != "") (
+        map (name: cfg.settings.${name} or null) [
+          "listen-http"
+          "listen-https"
+          "smtp-server-listen"
+        ]
+      );
+      isPrivileged =
+        address:
+        let
+          port = if lib.isString address then builtins.match ".*:([0-9]+)" address else null;
+        in
+        port == null || lib.toInt (lib.head port) < 1024;
+      capabilities = lib.optionalString (lib.any isPrivileged listenAddresses) "CAP_NET_BIND_SERVICE";
     in
     lib.mkIf cfg.enable {
       # to configure access control via the cli
@@ -125,12 +142,13 @@ in
           ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
           StateDirectory = "ntfy-sh";
           RuntimeDirectory = "ntfy-sh";
+          Restart = "on-failure";
 
           DynamicUser = true;
-          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+          AmbientCapabilities = capabilities;
           PrivateTmp = true;
           NoNewPrivileges = true;
-          CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+          CapabilityBoundingSet = capabilities;
           ProtectSystem = "full";
           ProtectKernelTunables = true;
           ProtectKernelModules = true;
