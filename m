From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ci/github-script/commits: prevent malicious PRs from dismissing cherry-pick reviews
Date: Mon, 07 Dec 2026 18:00:01 +0000
Message-ID: <598853.patch.e11bb95b602d@nixpkgs.nixlore.dev>
In-Reply-To: <598853@nixpkgs.nixlore.dev>
References: <598853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598853/commits/e11bb95b602d8e39bf0fe7ed51d18b01fe8729f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anthropic reported an issue in this code. (Report ANT-2026-CP0KXYN8)

Strictly interpreting the first paragraph and the "reproduction" section of the
report, it's based on a false premise: it says that "review keys incorporate
attacker-controlled content such as commit message text", which is just false
(it's hardcoded, basically the name of the github-script file that is calling
the function).

However, it does gesture in the direction of a real problem in the code:
it is possible to craft a diff or Not-cherry-picked-because message to contain
the special text "<!-- nixpkgs review key: [...]; resolved: true -->",
which, if included in a comment, would cause the review to be dismissed
automatically in the future.

Fix this by not rendering that text.

P.S. the report contains the word "gate" not one, not two, not three,
but four times! Oh, Claude...

(cherry picked from commit 5230bf6cc9019d7b5bb8f6a6f8a7f60f7f86d887)
---
 ci/github-script/commits.ts | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/commits.ts b/ci/github-script/commits.ts
index 75a2d36f3bcd..8b560d7684b2 100644
--- a/ci/github-script/commits.ts
+++ b/ci/github-script/commits.ts
@@ -400,7 +400,16 @@ export default async ({
         `\n\n_Hint: The full diffs are also available in the [runner logs](${job_url}) with slightly better highlighting._`,
       )
 
-    const body = core.summary.stringify()
+    let body = core.summary.stringify()
+    // Malicious diffs could contain a "nixpkgs review key" comment,
+    // which would allow an attacker to dismiss the review.
+    if (body.includes('nixpkgs review key: ')) {
+      body = body.replaceAll(
+        'nixpkgs review key: ',
+        '[redacted, see https://github.com/NixOS/nixpkgs/pull/598803]',
+      )
+    }
+
     core.summary.write()
 
     // Posting a review could fail for very long comments. This can only happen with
