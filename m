From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elm-graphql: fix updateScript
Date: Sun, 16 Nov 2025 18:09:51 +0000
Message-ID: <462313.patch.3a7b362b125f@nixpkgs.nixlore.dev>
In-Reply-To: <462313@nixpkgs.nixlore.dev>
References: <462313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462313/commits/3a7b362b125f7c1c78ed2b6f9c2358294de5834b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-graphql/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/update.sh b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
index 0829cdfec07b..fa4796a52eaa 100755
--- a/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
@@ -6,7 +6,7 @@ set -eu -o pipefail
 PACKAGE_DIR=$(realpath "$(dirname "$0")")
 
 # Update version, src and npm deps
-nix-update "$UPDATE_NIX_ATTR_PATH"
+nix-update "$UPDATE_NIX_ATTR_PATH" --version-regex "v(.*)"
 
 # Update elm deps
 cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/generator/elm.json" elm.json
