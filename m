From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: fix update script to preserve 0- version prefix
Date: Fri, 06 Feb 2026 13:41:42 +0000
Message-ID: <487622.patch.bdd026998a55@nixpkgs.nixlore.dev>
In-Reply-To: <487622@nixpkgs.nixlore.dev>
References: <487622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487622/commits/bdd026998a55730e411d563a296c43f11898ed65
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/althttpd/update.sh b/pkgs/by-name/al/althttpd/update.sh
index 66cb9c236d63..15e6d703cb52 100755
--- a/pkgs/by-name/al/althttpd/update.sh
+++ b/pkgs/by-name/al/althttpd/update.sh
@@ -27,7 +27,7 @@ commit_date=$(echo "$json_output" | jq -r '.date')
 if [ -z "$commit_date" ] || [ "$commit_date" = "null" ]; then
     commit_date=$(date +%Y-%m-%d)
 fi
-new_version="unstable-$commit_date"
+new_version="0-unstable-$commit_date"
 
 echo "Updating althttpd to $new_version (rev $new_rev)" >&2
 
