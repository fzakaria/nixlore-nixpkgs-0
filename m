From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporter-borgmatic: respect the listenAddress
Date: Thu, 01 Jan 2026 11:36:24 +0000
Message-ID: <475862.patch.bd3ff3d066d6@nixpkgs.nixlore.dev>
In-Reply-To: <475862@nixpkgs.nixlore.dev>
References: <475862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475862/commits/bd3ff3d066d66a6e9626a59001a5700d2be728b3
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for this option was added in
[0.4.0](https://github.com/maxim-mityutko/borgmatic-exporter/commit/1e73733c68a0248c33b880e990190f1c2a441e49).
---
 .../services/monitoring/prometheus/exporters/borgmatic.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix b/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
index 573230c3afca..b6b2c884a707 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
@@ -25,6 +25,7 @@ in
       ProtectHome = lib.mkForce false;
       ExecStart = ''
         ${pkgs.prometheus-borgmatic-exporter}/bin/borgmatic-exporter run \
+          --host ${cfg.listenAddress} \
           --port ${toString cfg.port} \
           --config ${toString cfg.configFile} \
           ${lib.concatMapStringsSep " " (f: lib.escapeShellArg f) cfg.extraFlags}
