From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/request-reviews: fix request-reviewers.sh
Date: Sun, 02 Nov 2025 16:11:05 +0000
Message-ID: <457838.patch.008ea3df2c95@nixpkgs.nixlore.dev>
In-Reply-To: <457838@nixpkgs.nixlore.dev>
References: <457838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457838/commits/008ea3df2c95416552f41029742603a36b883458
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently moved some code around and forgot to adjust the log line
here.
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
