From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pnpm_11: fix curl GITHUB_TOKEN parameter on update script
Date: Sun, 13 Sep 2026 15:44:25 +0000
Message-ID: <562923.patch.05b188e5e946@nixpkgs.nixlore.dev>
In-Reply-To: <562923@nixpkgs.nixlore.dev>
References: <562923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562923/commits/05b188e5e946f466fa36fc75793a96b93016ecf5
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e97c70d3e2e777ddff111564204bdb9f1edfa827)
---
 pkgs/development/tools/pnpm/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 5958e8787fe0..0f6e5fe36d3a 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -135,7 +135,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         set -eou pipefail
 
         curl_github() {
-            curl -L ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
+          curl -L ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$@"
         }
 
         latestTag=$(
