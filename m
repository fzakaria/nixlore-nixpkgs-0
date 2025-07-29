From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lasuite-meet: serve admin ui static assets via nginx
Date: Tue, 29 Jul 2025 14:21:06 +0000
Message-ID: <429362.patch.32ca49df92fe@nixpkgs.nixlore.dev>
In-Reply-To: <429362@nixpkgs.nixlore.dev>
References: <429362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429362/commits/32ca49df92feb0a3502a2fc47c0b4bc654925914
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-meet.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index 7bdfd362e3db..c1f1007c2886 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -434,6 +434,10 @@ in
           recommendedProxySettings = true;
         };
 
+        locations."/static" = {
+          root = "${cfg.backendPackage}/share";
+        };
+
         locations."/livekit" = mkIf cfg.livekit.enable {
           proxyPass = "http://localhost:${toString config.services.livekit.settings.port}";
           recommendedProxySettings = true;
