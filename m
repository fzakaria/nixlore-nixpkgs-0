From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-graphql: fix updateScript
Date: Mon, 24 Nov 2025 19:30:27 +0000
Message-ID: <464665.patch.14b08c968dce@nixpkgs.nixlore.dev>
In-Reply-To: <464665@nixpkgs.nixlore.dev>
References: <464665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464665/commits/14b08c968dcef8c1ebe48ade4753904ac39e2e32
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-graphql/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/update.sh b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
index fa4796a52eaa..01325ba27c01 100755
--- a/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
@@ -6,7 +6,7 @@ set -eu -o pipefail
 PACKAGE_DIR=$(realpath "$(dirname "$0")")
 
 # Update version, src and npm deps
-nix-update "$UPDATE_NIX_ATTR_PATH" --version-regex "v(.*)"
+nix-update "$UPDATE_NIX_ATTR_PATH" --version=unstable
 
 # Update elm deps
 cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/generator/elm.json" elm.json
