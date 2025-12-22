From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-synapse: put all services into a slice
Date: Mon, 22 Dec 2025 11:35:59 +0000
Message-ID: <473257.patch.f857b10382fe@nixpkgs.nixlore.dev>
In-Reply-To: <473257@nixpkgs.nixlore.dev>
References: <473257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473257/commits/f857b10382fe1999946fd550db53678ea07f0cdf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #279915

Makes it easier to configure e.g. resource restrictions for the entire
application.
---
 nixos/modules/services/matrix/synapse.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index ec5cf8aee8dd..58eb20815a98 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1441,6 +1441,10 @@ in
       gid = config.ids.gids.matrix-synapse;
     };
 
+    systemd.slices.system-synapse = {
+      description = "Matrix reference homeserver";
+    };
+
     systemd.targets.matrix-synapse = lib.mkIf hasWorkers {
       description = "Synapse Matrix parent target";
       wants = [ "network-online.target" ];
@@ -1480,6 +1484,7 @@ in
             ExecReload = "${pkgs.util-linux}/bin/kill -HUP $MAINPID";
             Restart = "on-failure";
             UMask = "0077";
+            Slice = "system-synapse.slice";
 
             # Security Hardening
             # Refer to systemd.exec(5) for option descriptions.
