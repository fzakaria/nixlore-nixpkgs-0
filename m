From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script: fix maintainer merge tip
Date: Wed, 07 Oct 2026 17:08:49 +0000
Message-ID: <571420.patch.8ccd132695f9@nixpkgs.nixlore.dev>
In-Reply-To: <571420@nixpkgs.nixlore.dev>
References: <571420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571420/commits/8ccd132695f99f191ebaca6453f496152d282f30
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Show the eligible maintainer tip only when the third checklist
condition passes. This prevents the tip from suggesting that
maintainers can merge a pull request that needs committer approval.

Fix https://github.com/NixOS/nixpkgs/issues/566503.

Assisted-by: OpenAI Codex (GPT-6)
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 ci/github-script/merge.ts | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/merge.ts b/ci/github-script/merge.ts
index 3abb9363ce2f..f726f34952f6 100644
--- a/ci/github-script/merge.ts
+++ b/ci/github-script/merge.ts
@@ -416,7 +416,11 @@ export async function handleMerge({
       '',
     ]
 
-    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
+    if (
+      Object.values(checklist['PR is at least one of:']).some(Boolean) &&
+      eligible.size > 0 &&
+      !eligible.has(comment.user.id)
+    ) {
       const users = await Promise.all(
         Array.from(eligible, async (id) => (await getUser(id))?.login),
       )
