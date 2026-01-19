From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] nixos/sachet: replace systemd `script` with `ExecStart{,Pre}`
Date: Mon, 19 Jan 2026 14:25:15 +0000
Message-ID: <481640.patch.9b45a2f2f849@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/9b45a2f2f8494f251df8629e586c62a80e20e37b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/sachet.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
index c0b47c9e4f4f..bc0b6d980677 100644
--- a/nixos/modules/services/monitoring/prometheus/sachet.nix
+++ b/nixos/modules/services/monitoring/prometheus/sachet.nix
@@ -70,14 +70,13 @@ in
         "network.target"
         "network-online.target"
       ];
-      script = ''
-        ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /tmp/sachet.yaml
-        exec ${pkgs.prometheus-sachet}/bin/sachet -config /tmp/sachet.yaml -listen-address ${cfg.address}:${toString cfg.port}
-      '';
 
       serviceConfig = {
         Restart = "always";
 
+        ExecStartPre = "${pkgs.envsubst}/bin/envsubst -i '${configFile}' -o /tmp/sachet.yaml";
+        ExecStart = "${pkgs.prometheus-sachet}/bin/sachet -config /tmp/sachet.yaml -listen-address ${cfg.address}:${toString cfg.port}";
+
         ProtectSystem = "strict";
         ProtectHome = true;
         ProtectKernelTunables = true;
