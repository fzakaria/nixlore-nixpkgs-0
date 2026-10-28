From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: don't count PR author as a default reviewer
Date: Wed, 28 Oct 2026 13:10:08 +0000
Message-ID: <580046.patch.03ebcfca96cc@nixpkgs.nixlore.dev>
In-Reply-To: <580046@nixpkgs.nixlore.dev>
References: <580046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580046/commits/03ebcfca96cc71d143ac16fd48c2c549c4172cfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/567241#issuecomment-6387518337

(cherry picked from commit 687ba35b18641ed29198464b96eade05c87799d3)
---
 ci/github-script/bot.ts | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/bot.ts b/ci/github-script/bot.ts
index 5ff55f666ba7..729bcb83abc5 100644
--- a/ci/github-script/bot.ts
+++ b/ci/github-script/bot.ts
@@ -529,10 +529,21 @@ export default async ({
           ),
         ).map((id) => parseInt(id))
 
+        const hasNoDefaultReviewersFrom = (
+          idsOrLogins: number[] | string[],
+        ) => {
+          if (idsOrLogins.length !== 1) return idsOrLogins.length === 0
+
+          return typeof idsOrLogins[0] === 'number'
+            ? idsOrLogins[0] === pull_request.user.id
+            : idsOrLogins[0].toLowerCase() ===
+                pull_request.user.login.toLowerCase()
+        }
+
         prLabels['7.no default reviewers'] =
-          user_maintainers.length === 0 &&
-          team_maintainers.length === 0 &&
-          owners.length === 0
+          hasNoDefaultReviewersFrom(user_maintainers) &&
+          hasNoDefaultReviewersFrom(team_maintainers) &&
+          hasNoDefaultReviewersFrom(owners)
 
         // We set this label earlier already, but the current PR state can be very different
         // after handleReviewers has requested reviews, so update it in this case to prevent
