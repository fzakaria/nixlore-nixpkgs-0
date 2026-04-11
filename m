From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] gnucash: fix update-script
Date: Sat, 11 Apr 2026 09:41:57 +0000
Message-ID: <508917.patch.df07b7c806c7@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/df07b7c806c71a32048bafd7f86c63954c390718
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2089c8cb9479381e7353951d30a206f33b355ab)
---
 pkgs/by-name/gn/gnucash/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/update.sh b/pkgs/by-name/gn/gnucash/update.sh
index b339fd4a7c7c..75621a04d8dd 100755
--- a/pkgs/by-name/gn/gnucash/update.sh
+++ b/pkgs/by-name/gn/gnucash/update.sh
@@ -19,6 +19,6 @@ src_doc_hash=$(nix-prefetch-github Gnucash gnucash-docs --rev "$latest_version"
 src_doc_hash=$(nix-hash --to-sri --type sha256 "$src_doc_hash")
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
-sed -i default.nix -e "s|$old_src_hash|$src_hash|"
-sed -i default.nix -e "s|$old_src_doc_hash|$src_doc_hash|"
-sed -i default.nix -e "/ version =/s|\"${UPDATE_NIX_OLD_VERSION}\"|\"${latest_version}\"|"
+sed -i package.nix -e "s|$old_src_hash|$src_hash|"
+sed -i package.nix -e "s|$old_src_doc_hash|$src_doc_hash|"
+sed -i package.nix -e "/ version =/s|\"${UPDATE_NIX_OLD_VERSION}\"|\"${latest_version}\"|"
