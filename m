From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ente: add and respect services.ente.api.settings.http.port option
Date: Mon, 24 Aug 2026 09:26:30 +0000
Message-ID: <555998.patch.3701f034ab4a@nixpkgs.nixlore.dev>
In-Reply-To: <555998@nixpkgs.nixlore.dev>
References: <555998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555998/commits/3701f034ab4ac7429d4461a5a5416d650f88cbab
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows binding to a port other than the default (somewhat crowded)
port 8080. It was already possible to set this option, but
api.nginx.enable would still point to :8080 previously.
---
 nixos/modules/services/web-apps/ente.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
index 63d237350c4c..780d0f7c9e32 100644
--- a/nixos/modules/services/web-apps/ente.nix
+++ b/nixos/modules/services/web-apps/ente.nix
@@ -145,6 +145,14 @@ in
               };
             };
 
+            http = {
+              port = mkOption {
+                type = types.port;
+                default = 8080;
+                description = "The HTTP port for the museum API service.";
+              };
+            };
+
             db = {
               host = mkOption {
                 type = types.str;
@@ -286,7 +294,7 @@ in
       services.nginx = mkIf cfgApi.nginx.enable {
         enable = true;
         upstreams.museum = {
-          servers."localhost:8080" = { };
+          servers."localhost:${toString cfgApi.settings.http.port}" = { };
           extraConfig = ''
             zone museum 64k;
             keepalive 20;
