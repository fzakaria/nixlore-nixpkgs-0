From: "Freya Andromeda" <melinoe@ucc.asn.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus: fix incus containers being wrongly restarted on package update whilst softDaemonRestart is set
Date: Wed, 08 Jul 2026 02:24:12 +0000
Message-ID: <539440.patch.2e947118ea6e@nixpkgs.nixlore.dev>
In-Reply-To: <539440@nixpkgs.nixlore.dev>
References: <539440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539440/commits/2e947118ea6e9cf5c65c6feb6f1573a2d10d122a
X-GitHub-Login: lady-melinoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When softDaemonRestart is enabled, containers and virtual machines still get restarted when incus updates
Disabling stopIfChanged on both incus-startup and incus fixes this
---
 nixos/modules/virtualisation/incus.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 7d94e9621977..52f34ccd8378 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -446,6 +446,8 @@ in
       ]
       ++ lib.optionals (cfg.useACMEHost != null) [ "acme-${cfg.useACMEHost}.service" ];
 
+      stopIfChanged = lib.mkIf cfg.softDaemonRestart false;
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/incusd --group incus-admin";
         ExecStartPost = "${cfg.package}/bin/incusd waitready --timeout=${cfg.startTimeout}";
@@ -504,6 +506,7 @@ in
 
       # restarting this service will affect instances
       restartIfChanged = false;
+      stopIfChanged = false;
 
       serviceConfig = {
         ExecStart = "${incus-startup} start";
