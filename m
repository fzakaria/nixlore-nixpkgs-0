From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lasuite-docs: fix styling on admin pages
Date: Wed, 21 Jan 2026 15:56:58 +0000
Message-ID: <482329.patch.c61b71e2da42@nixpkgs.nixlore.dev>
In-Reply-To: <482329@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329/commits/c61b71e2da42d651b64dc91510c71a02217c2b6a
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-docs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index c5f1a4ed6a3b..9e959e1973f4 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -529,6 +529,11 @@ in
           recommendedProxySettings = true;
         };
 
+        locations."/static/admin" = {
+          proxyPass = "http://${cfg.bind}";
+          recommendedProxySettings = true;
+        };
+
         locations."/collaboration/ws/" = {
           proxyPass = "http://localhost:${toString cfg.collaborationServer.port}";
           recommendedProxySettings = true;
