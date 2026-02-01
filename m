From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ci/github-script/reviews: make event parameter optional
Date: Sun, 01 Feb 2026 05:29:43 +0000
Message-ID: <485846.patch.f664e7829611@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/f664e78296115f01310aaf7d88108f93ae991efd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postReview function has a default value for event, so the JSDoc
type should mark it as optional with ?. Found by TypeScript.
---
 ci/github-script/reviews.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/reviews.js b/ci/github-script/reviews.js
index 7041fdae1f10..e2a3cdc33390 100644
--- a/ci/github-script/reviews.js
+++ b/ci/github-script/reviews.js
@@ -126,7 +126,7 @@ async function dismissReviews({ github, context, core, dry, reviewKey }) {
  *  core: import('@actions/core'),
  *  dry: boolean,
  *  body: string,
- *  event: keyof eventToState,
+ *  event?: keyof eventToState,
  *  reviewKey: string,
  * }} PostReviewProps
  */
