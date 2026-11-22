From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] losslesscut: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:40 +0000
Message-ID: <591897.patch.752c8bd9100c@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/752c8bd9100ca3329743fbc6af5f28d8ebb34048
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/lo/losslesscut/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index be215b6fb853..b14227ad3919 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -20,4 +20,4 @@ src=$(nix-build --no-link "$PWD" -A "$UPDATE_NIX_PNAME.src")
 yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$ROOT/missing-hashes.json"
 
 # Update offlineCache
-nix-update "$UPDATE_NIX_PNAME" --version skip
+nix-update "$UPDATE_NIX_PNAME" --version skip --no-src
