From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] joplin-cli: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:38 +0000
Message-ID: <591897.patch.15f45f653d5a@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/15f45f653d5a1569b01186f5f315622588ba601d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/jo/joplin-cli/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-cli/update.sh b/pkgs/by-name/jo/joplin-cli/update.sh
index 7bc1de59d2aa..cbcc94cabaa2 100755
--- a/pkgs/by-name/jo/joplin-cli/update.sh
+++ b/pkgs/by-name/jo/joplin-cli/update.sh
@@ -21,4 +21,4 @@ yarn-berry-fetcher missing-hashes yarn.lock >"$PACKAGE_DIR/missing-hashes.json"
 popd
 rm -rf "$WORKDIR"
 
-nix-update "$UPDATE_NIX_PNAME" --version skip || true
+nix-update "$UPDATE_NIX_PNAME" --version skip --no-src || true
