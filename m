From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/request-reviews: fix request-reviewers.sh
Date: Sun, 02 Nov 2025 16:21:15 +0000
Message-ID: <457839.patch.3da19cebc317@nixpkgs.nixlore.dev>
In-Reply-To: <457839@nixpkgs.nixlore.dev>
References: <457839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457839/commits/3da19cebc317c4428b057a7847ddda32c0d29cd3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently moved some code around and forgot to adjust the log line
here.

(cherry picked from commit 008ea3df2c95416552f41029742603a36b883458)
---
 ci/request-reviews/request-reviewers.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/request-reviews/request-reviewers.sh b/ci/request-reviews/request-reviewers.sh
index b4288669db93..a7cde16eb97b 100755
--- a/ci/request-reviews/request-reviewers.sh
+++ b/ci/request-reviews/request-reviewers.sh
@@ -59,7 +59,7 @@ while read -r handle && [[ -n "$handle" ]]; do
             "/orgs/$org/teams/$team/members" \
             --jq '.[].login' > "$tmp/team-members"
         readarray -t members < "$tmp/team-members"
-        log "Team $entry has these members: ${members[*]}"
+        log "Team $handle has these members: ${members[*]}"
 
         for user in "${members[@]}"; do
             users[${user,,}]=
