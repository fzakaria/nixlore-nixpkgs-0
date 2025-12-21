From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: fix LoadCredential syntax
Date: Sun, 21 Dec 2025 21:50:54 +0000
Message-ID: <473091.patch.7ab2d9de49e9@nixpkgs.nixlore.dev>
In-Reply-To: <473091@nixpkgs.nixlore.dev>
References: <473091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473091/commits/7ab2d9de49e9fd0b86489e8c1cd7542f85d4bf69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LoadCredential separates the name and path with `:` not `=`. Previously
starting the service with a configured password file would emit a
systemd warning that the credential is being ignored

(cherry picked from commit 03eacf6c968c82ce3c540240acf4959cb6fb0a25)
---
 nixos/modules/services/web-apps/photoprism.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index f4b91288b1d2..b0688904536e 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -123,10 +123,10 @@ in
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
