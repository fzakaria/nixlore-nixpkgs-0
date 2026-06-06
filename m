From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kavita: fix update-script for by-name
Date: Sat, 06 Jun 2026 21:31:01 +0000
Message-ID: <528952.patch.ffff8775afff@nixpkgs.nixlore.dev>
In-Reply-To: <528952@nixpkgs.nixlore.dev>
References: <528952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528952/commits/ffff8775afff987b3a05938089967ee44d9dbc65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1b42099abfe45b694226883fc75c10dd3f7dc5d)
---
 pkgs/by-name/ka/kavita/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kavita/update.sh b/pkgs/by-name/ka/kavita/update.sh
index c2d793dc5e3f..ea0b3ea73886 100755
--- a/pkgs/by-name/ka/kavita/update.sh
+++ b/pkgs/by-name/ka/kavita/update.sh
@@ -14,7 +14,7 @@ popd
 update-source-version kavita "$latest_version"
 
 pushd "$(dirname "${BASH_SOURCE[0]}")"
-sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'"$npmDepsHash"'"#' -i default.nix
+sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'"$npmDepsHash"'"#' -i package.nix
 popd
 
 $(nix-build -A kavita.backend.fetch-deps --no-out-link)
