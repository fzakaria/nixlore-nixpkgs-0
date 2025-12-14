From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] photoprism: fix LoadCredential syntax
Date: Sun, 14 Dec 2025 03:01:41 +0000
Message-ID: <470595.patch.03eacf6c968c@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/03eacf6c968c82ce3c540240acf4959cb6fb0a25
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LoadCredential separates the name and path with `:` not `=`. Previously
starting the service with a configured password file would emit a
systemd warning that the credential is being ignored
---
 nixos/modules/services/web-apps/photoprism.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index fc61ba7b0439..0e2bc11de04e 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -135,10 +135,10 @@ in
         ];
 
         LoadCredential = [
-          (lib.optionalString (cfg.passwordFile != null) "PHOTOPRISM_ADMIN_PASSWORD_FILE=${cfg.passwordFile}")
+          (lib.optionalString (cfg.passwordFile != null) "PHOTOPRISM_ADMIN_PASSWORD_FILE:${cfg.passwordFile}")
           (lib.optionalString (
             cfg.databasePasswordFile != null
-          ) "PHOTOPRISM_DATABASE_PASSWORD=${cfg.databasePasswordFile}")
+          ) "PHOTOPRISM_DATABASE_PASSWORD:${cfg.databasePasswordFile}")
         ];
 
         LockPersonality = true;
