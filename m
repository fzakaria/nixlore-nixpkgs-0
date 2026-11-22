From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] openrefine: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:44 +0000
Message-ID: <591897.patch.d97e360e4bb8@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/d97e360e4bb8a135f04af10b0e2067cbbd1c8f9d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openrefine/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrefine/update.sh b/pkgs/by-name/op/openrefine/update.sh
index 545a5bd4e198..c33962cd454f 100755
--- a/pkgs/by-name/op/openrefine/update.sh
+++ b/pkgs/by-name/op/openrefine/update.sh
@@ -3,8 +3,7 @@
 
 set -euxo pipefail
 
-nix-update "${UPDATE_NIX_ATTR_PATH}"
-nix-update "${UPDATE_NIX_ATTR_PATH}.npmPkg" --version=skip
+nix-update "${UPDATE_NIX_ATTR_PATH}" --subpackage npmPkg
 
 FILE="$(nix-instantiate --eval -E 'with import ./. {}; (builtins.unsafeGetAttrPos "version" '"${UPDATE_NIX_ATTR_PATH}"').file' | tr -d '"')"
 
