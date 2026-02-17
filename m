From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/pangolin: use new services.traefik.plugins option
Date: Tue, 17 Feb 2026 21:30:45 +0000
Message-ID: <491513.patch.ecc07dd92eff@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/ecc07dd92effcff5ad48e004e32351dc4266d1ae
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/services/networking/pangolin.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 13252670cc72..f090956a8b8f 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -435,16 +435,12 @@ in
     services.traefik = {
       enable = true;
       supplementaryGroups = [ "fossorial" ];
+      localPlugins = [ pkgs.fosrl-badger ];
       static.settings = {
         providers.http = {
           endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
           pollInterval = "5s";
         };
-        # TODO to change this once #437073 is merged.
-        experimental.plugins.badger = {
-          moduleName = "github.com/fosrl/badger";
-          version = "v1.2.0";
-        };
         certificatesResolvers.letsencrypt.acme =
           (
             if finalSettings.domains.domain1.prefer_wildcard_cert then
