From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/immich: fix punctuation for services.immich.database.createDB
Date: Thu, 30 Jul 2026 11:05:03 +0000
Message-ID: <547371.patch.f493e86f6998@nixpkgs.nixlore.dev>
In-Reply-To: <547371@nixpkgs.nixlore.dev>
References: <547371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547371/commits/f493e86f6998c38fdfdcddbec4a5a4e9f55e9826
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkEnableOption already adds a dot at the end of the description, so this
resulted in double dot.
---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 4334bcf760d4..fc80faf73504 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -232,7 +232,7 @@ in
         // {
           default = true;
         };
-      createDB = mkEnableOption "the automatic creation of the database for immich." // {
+      createDB = mkEnableOption "the automatic creation of the database for immich" // {
         default = true;
       };
       name = mkOption {
