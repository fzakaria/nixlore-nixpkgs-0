From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] aws-cdk-cli: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:32 +0000
Message-ID: <591897.patch.d7d6de9d4d03@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/d7d6de9d4d034eaa1ed913ec39d8bcbbbdf20d24
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/aw/aws-cdk-cli/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-cdk-cli/update.sh b/pkgs/by-name/aw/aws-cdk-cli/update.sh
index e035b03d31b2..d924ec3a4c6a 100755
--- a/pkgs/by-name/aw/aws-cdk-cli/update.sh
+++ b/pkgs/by-name/aw/aws-cdk-cli/update.sh
@@ -20,4 +20,4 @@ src_path=$(nix-build --attr "$UPDATE_NIX_PNAME.src" --no-link)
 yarn-berry-fetcher missing-hashes "$src_path/yarn.lock" >"$package_dir/missing-hashes.json"
 
 # Regenerate the hash of the Yarn offline cache after updating its missing hashes.
-nix-update "$UPDATE_NIX_PNAME" --version skip
+nix-update "$UPDATE_NIX_PNAME" --version skip --no-src
