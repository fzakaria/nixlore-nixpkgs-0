From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] uppy-companion: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:57 +0000
Message-ID: <591897.patch.cbf1d1db51ea@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/cbf1d1db51ea32ce4eafbc8361bcace19448ed48
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/up/uppy-companion/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/uppy-companion/update.sh b/pkgs/by-name/up/uppy-companion/update.sh
index 9280c873158f..de5d47cc0d00 100755
--- a/pkgs/by-name/up/uppy-companion/update.sh
+++ b/pkgs/by-name/up/uppy-companion/update.sh
@@ -25,4 +25,4 @@ yarn-berry-fetcher missing-hashes yarn.lock >"$PACKAGE_DIR/missing-hashes.json"
 popd
 rm -rf "$WORKDIR"
 
-nix-update "$UPDATE_NIX_PNAME" --version skip || true
+nix-update "$UPDATE_NIX_PNAME" --version skip --no-src || true
