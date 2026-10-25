From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] losslesscut: fix update.sh
Date: Sun, 25 Oct 2026 13:36:35 +0000
Message-ID: <578801.patch.e3079ad0970b@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/e3079ad0970b32d414ebdd1f6bcc8474f954cc94
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add --src-only to the first nix-update call.

Assisted-by: claude-code: claude-opus-5.5
---
 pkgs/by-name/lo/losslesscut/update.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index 612820739d94..be215b6fb853 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -12,9 +12,12 @@ if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
     exit 0
 fi
 
-nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion"
+# Update version and src.hash
+nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion" --src-only
 
+# Update missing-hashes.json
 src=$(nix-build --no-link "$PWD" -A "$UPDATE_NIX_PNAME.src")
 yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$ROOT/missing-hashes.json"
 
+# Update offlineCache
 nix-update "$UPDATE_NIX_PNAME" --version skip
