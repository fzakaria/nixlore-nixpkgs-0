From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/pangolin: use new services.traefik.plugins option
Date: Tue, 26 Aug 2025 10:15:19 +0000
Message-ID: <437073.patch.2b5383fab8bc@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/2b5383fab8bcc1dc0b5928035c632dce0d546e74
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/services/networking/pangolin.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 8f5b78ec7e11..e8ae2daf936c 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -433,16 +433,12 @@ in
       enable = true;
       group = "fossorial";
       dataDir = "${cfg.dataDir}/config/traefik";
+      plugins = [ pkgs.fosrl-badger ];
       staticConfigOptions = {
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
