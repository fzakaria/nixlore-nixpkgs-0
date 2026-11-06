From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/review: minimize comments when backport commit check is dismissed
Date: Fri, 06 Nov 2026 19:07:41 +0000
Message-ID: <584128.patch.f551adf55b06@nixpkgs.nixlore.dev>
In-Reply-To: <584128@nixpkgs.nixlore.dev>
References: <584128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584128/commits/f551adf55b06052b1a17525b7a58c0ddc8e35d5a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/review.yml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
index e9dec9c42d5e..794b6d00a89d 100644
--- a/.github/workflows/review.yml
+++ b/.github/workflows/review.yml
@@ -65,7 +65,10 @@ jobs:
                     // are encouraged to manually dismiss if they're not relevant.
                     // When a CI-generated review is dismissed, this job automatically minimizes
                     // it, preventing it from cluttering the PR.
-                    if (review.user?.login == 'github-actions[bot]' && review.state == 'DISMISSED')
+                    if (
+                      ['github-actions[bot]', 'nixpkgs-commit-check[bot]'].includes(review.user?.login) &&
+                      review.state == 'DISMISSED'
+                    )
                       return github.graphql(`
                         mutation($node_id:ID!) {
                           minimizeComment(input: {
