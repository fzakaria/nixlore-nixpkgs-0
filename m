From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] wezterm: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:59 +0000
Message-ID: <591897.patch.6b94901d1fa7@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/6b94901d1fa779e7928be205f8c9c20d9eba51ba
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/we/wezterm/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
index d7b561697c12..2c939717da19 100755
--- a/pkgs/by-name/we/wezterm/update.sh
+++ b/pkgs/by-name/we/wezterm/update.sh
@@ -23,7 +23,7 @@ FETCH_JSON=$(nix-prefetch-git --url "https://github.com/$OWNER/$REPO" --rev "$LA
 FETCH_HASH=$(echo "$FETCH_JSON" | jq --raw-output .hash)
 
 (cd "$NIXPKGS_ROOT" && update-source-version "$PACKAGE_NIX_ATTR_PATH" "$NEW_VERSION" "$FETCH_HASH" --rev="$LATEST_REV" --ignore-same-version --print-changes)
-(cd "$NIXPKGS_ROOT" && nix-update --version=skip "$PACKAGE_NIX_ATTR_PATH")
+(cd "$NIXPKGS_ROOT" && nix-update --version=skip --no-src "$PACKAGE_NIX_ATTR_PATH")
 
 sed -i -e "s#version = \".*\"#version = \"$NEW_VERSION\"#" "$NIXPKGS_ROOT/pkgs/by-name/we/wezterm/package.nix"
 
