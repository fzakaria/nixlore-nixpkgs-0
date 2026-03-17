From: "Ujaan Das" <79176268+ujaandas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-dashboard: fix SPA routing by falling back to index.html
Date: Tue, 17 Mar 2026 18:56:24 +0000
Message-ID: <500798.patch.835cc752a739@nixpkgs.nixlore.dev>
In-Reply-To: <500798@nixpkgs.nixlore.dev>
References: <500798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500798/commits/835cc752a7391fe66418fc93946bd26f379dbcc5
X-GitHub-Login: ujaandas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird/dashboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
index 4efe1f4dfba3..b558ff28c2ad 100644
--- a/nixos/modules/services/networking/netbird/dashboard.nix
+++ b/nixos/modules/services/networking/netbird/dashboard.nix
@@ -171,7 +171,7 @@ in
         root = cfg.finalDrv;
 
         locations = {
-          "/".tryFiles = "$uri $uri.html $uri/ =404";
+          "/".tryFiles = "$uri $uri/ /index.html";
 
           "= /404.html".extraConfig = ''
             internal;
