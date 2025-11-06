From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: fix collaborator warning
Date: Thu, 06 Nov 2025 09:29:13 +0000
Message-ID: <459092.patch.3b86cb066230@nixpkgs.nixlore.dev>
In-Reply-To: <459092@nixpkgs.nixlore.dev>
References: <459092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459092/commits/3b86cb066230fe77a94a5eca9dc54d4e076da436
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced shortly before merge of the reviewers.js file, but
not actually tested - I thought it was not easy to find a PR triggering
this warning. However, the scheduled run told me otherwise: The
staging-next PR is the perfect candidate.

(cherry picked from commit d76ffa4136064a493b1d1541c8c5d2520409e9bb)
---
 ci/github-script/reviewers.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 81ad151264a1..2ac0d346f369 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -55,7 +55,7 @@ async function handleReviewers({
           return username
         } catch (e) {
           if (e.status !== 404) throw e
-          core.warn(
+          core.warning(
             `PR #${pull_number}: User ${username} cannot be requested for review because they don't exist or are not a repository collaborator, ignoring. They probably missed the automated invite to the maintainers team (see <https://github.com/NixOS/nixpkgs/issues/234293>).`,
           )
         }
