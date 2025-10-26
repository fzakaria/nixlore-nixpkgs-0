From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] nixos/nginx: concatLists map -> concatMap
Date: Sun, 26 Oct 2025 11:13:06 +0000
Message-ID: <455788.patch.7943cc4289bd@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/7943cc4289bd04c9d6c001df1c7ab82190f86342
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 26fe0bbac7aa..8b6e626131fd 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1484,7 +1484,7 @@ in
         description = "Nginx Web Server";
         wantedBy = [ "multi-user.target" ];
         wants = lib.optionals (!cfg.enableReload) (
-          concatLists (map (certName: [ "acme-${certName}.service" ]) vhostCertNames)
+          concatMap (certName: [ "acme-${certName}.service" ]) vhostCertNames
         );
         after = [
           "network.target"
