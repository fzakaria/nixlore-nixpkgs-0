From: "Stephen Brandt" <stephen@stephenbrandt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haguichi: Change update script to exclude releases for elementary OS also by name
Date: Sat, 14 Nov 2026 16:37:05 +0000
Message-ID: <588262.patch.0f6d4ebd5a4f@nixpkgs.nixlore.dev>
In-Reply-To: <588262@nixpkgs.nixlore.dev>
References: <588262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588262/commits/0f6d4ebd5a4feb53fb4a2dea803e790189409379
X-GitHub-Login: ztefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haguichi/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/haguichi/update.sh b/pkgs/by-name/ha/haguichi/update.sh
index 49a76a79d7ae..aeddd5e62d13 100755
--- a/pkgs/by-name/ha/haguichi/update.sh
+++ b/pkgs/by-name/ha/haguichi/update.sh
@@ -5,7 +5,7 @@ set -euo pipefail
 
 version="$(
     curl -s https://api.github.com/repos/ztefn/haguichi/releases |
-    jq '.[] | select(.target_commitish!="elementary") | .tag_name' --raw-output |
+    jq '.[] | select(.target_commitish!="elementary" and (.name | contains("elementary") | not)) | .tag_name' --raw-output |
     sort --version-sort --reverse |
     head -n1
 )"
