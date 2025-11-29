From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: adapt update script to move to by-name
Date: Sat, 29 Nov 2025 14:16:53 +0000
Message-ID: <466278.patch.6379f32bd64a@nixpkgs.nixlore.dev>
In-Reply-To: <466278@nixpkgs.nixlore.dev>
References: <466278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466278/commits/6379f32bd64a020e46d5cf0b11fb6f612b71918c
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow-up on #454102
---
 pkgs/by-name/an/anki/update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anki/update.sh b/pkgs/by-name/an/anki/update.sh
index 715e6dfa0036..f325cde4c8a6 100755
--- a/pkgs/by-name/an/anki/update.sh
+++ b/pkgs/by-name/an/anki/update.sh
@@ -30,7 +30,7 @@ tag_sha="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github
 rev="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/ankitects/anki/git/tags/$tag_sha" | jq -r '.object.sha')"
 
 nixpkgs="$(git rev-parse --show-toplevel)"
-scriptDir="$nixpkgs/pkgs/games/anki"
+scriptDir="$nixpkgs/pkgs/by-name/an/anki"
 
 ver=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).anki.version" | tr -d '"')
 
@@ -51,7 +51,7 @@ yarnHash=$(yarn-berry-fetcher prefetch $TMPDIR/yarn.lock $TMPDIR/missing-hashes.
 echo "Copying missing-hashes.json back into nixpkgs"
 cp $TMPDIR/missing-hashes.json "$scriptDir/missing-hashes.json"
 
-sed -i -E "s|yarnHash = \".*\"|yarnHash = \"$yarnHash\"|" "$scriptDir/default.nix"
+sed -i -E "s|yarnHash = \".*\"|yarnHash = \"$yarnHash\"|" "$scriptDir/package.nix"
 
 echo "yarnHash updated"
 echo "Regenerating uv-deps.json"
@@ -82,8 +82,8 @@ echo "Wrote uv-deps.json"
 
 srcHash="$(nix-prefetch-github ankitects anki --fetch-submodules --rev "$tag" --json | jq -r '.hash')"
 
-sed -i "s|version = \".*\";|version = \"$tag\";|" "$scriptDir/default.nix"
-sed -i "s|rev = \".*\";|rev = \"$rev\";|" "$scriptDir/default.nix"
-sed -i "s|srcHash = \".*\";|srcHash = \"$srcHash\";|" "$scriptDir/default.nix"
+sed -i "s|version = \".*\";|version = \"$tag\";|" "$scriptDir/package.nix"
+sed -i "s|rev = \".*\";|rev = \"$rev\";|" "$scriptDir/package.nix"
+sed -i "s|srcHash = \".*\";|srcHash = \"$srcHash\";|" "$scriptDir/package.nix"
 
 touch $TMPDIR/.done
