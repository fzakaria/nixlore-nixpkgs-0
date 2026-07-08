From: "Freya Andromeda" <melinoe@ucc.asn.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus: fix incus containers being wrongly restarted on package update whilst softDaemonRestart is set
Date: Wed, 08 Jul 2026 10:45:36 +0000
Message-ID: <539550.patch.ce9342a2531e@nixpkgs.nixlore.dev>
In-Reply-To: <539550@nixpkgs.nixlore.dev>
References: <539550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539550/commits/ce9342a2531e3f501c6bf291ced9c3f1cf9b6cce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When softDaemonRestart is enabled, containers and virtual machines still get restarted when incus updates
Disabling stopIfChanged on both incus-startup and incus fixes this

(cherry picked from commit 2e947118ea6e9cf5c65c6feb6f1573a2d10d122a)
---
 nixos/modules/virtualisation/incus.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 466e359c3147..a6557373db0c 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -434,6 +434,8 @@ in
       ]
       ++ lib.optionals (cfg.useACMEHost != null) [ "acme-${cfg.useACMEHost}.service" ];
 
+      stopIfChanged = lib.mkIf cfg.softDaemonRestart false;
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/incusd --group incus-admin";
         ExecStartPost = "${cfg.package}/bin/incusd waitready --timeout=${cfg.startTimeout}";
@@ -492,6 +494,7 @@ in
 
       # restarting this service will affect instances
       restartIfChanged = false;
+      stopIfChanged = false;
 
       serviceConfig = {
         ExecStart = "${incus-startup} start";
