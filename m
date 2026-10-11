From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script/commits: extract cherry-pick logic to functions
Date: Sun, 11 Oct 2026 17:46:47 +0000
Message-ID: <572900.patch.e051ed5d7202@nixpkgs.nixlore.dev>
In-Reply-To: <572900@nixpkgs.nixlore.dev>
References: <572900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572900/commits/e051ed5d7202ef6cd5c5db3bf167507c6dcda957
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/commits.ts | 82 +++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 30 deletions(-)

diff --git a/ci/github-script/commits.ts b/ci/github-script/commits.ts
index 479b0c19d054..75a2d36f3bcd 100644
--- a/ci/github-script/commits.ts
+++ b/ci/github-script/commits.ts
@@ -60,6 +60,49 @@ function isIgnoredBranchError(error: unknown) {
   )
 }
 
+export function cherryPickedFromSha(message: string): string | undefined {
+  // Using the last line with "cherry" + hash, because a chained backport
+  // can result in multiple of those lines. Only the last one counts.
+  return Array.from(message.matchAll(/cherry.*([0-9a-f]{40})/g))
+    .at(-1)
+    ?.at(1)
+}
+
+interface ShaIsInDevelopmentBranchProps {
+  github: InstanceType<typeof GitHub>
+  context: typeof actionsContext
+  sha: string
+}
+export async function shaIsInDevelopmentBranch({
+  github,
+  context,
+  sha,
+}: ShaIsInDevelopmentBranchProps): Promise<boolean> {
+  let branches: string[] | undefined
+  try {
+    branches = (
+      await github.request<CommitBranches>({
+        // This is an undocumented endpoint to fetch the branches a commit is part of.
+        // There is no equivalent in neither the REST nor the GraphQL API.
+        // The endpoint itself is unlikely to go away, because GitHub uses it to display
+        // the list of branches on the detail page of a commit.
+        url: `https://github.com/${context.repo.owner}/${context.repo.repo}/branch_commits/${sha}`,
+        headers: {
+          accept: 'application/json',
+        },
+      })
+    ).data.branches
+      .map(({ branch }) => branch)
+      .filter((branch) => classify(branch).type.includes('development'))
+  } catch (e) {
+    // For some unknown reason a 404 error comes back as 500 without any more details in a GitHub Actions runner.
+    // Ignore these to return a regular error message below.
+    if (!isIgnoredBranchError(e)) throw e
+  }
+
+  return branches !== undefined && branches.length > 0
+}
+
 export default async ({
   github,
   context,
@@ -103,13 +146,9 @@ export default async ({
           type: 'no-cherry-pick',
         }
 
-      // Using the last line with "cherry" + hash, because a chained backport
-      // can result in multiple of those lines. Only the last one counts.
-      const cherry = Array.from(
-        commit.message.matchAll(/cherry.*([0-9a-f]{40})/g),
-      ).at(-1)
+      const original_sha = cherryPickedFromSha(commit.message)
 
-      if (!cherry)
+      if (!original_sha)
         return {
           sha,
           commit,
@@ -118,30 +157,13 @@ export default async ({
           type: 'no-commit-hash',
         }
 
-      const original_sha = cherry[1]
-
-      let branches: string[] | undefined
-      try {
-        branches = (
-          await github.request<CommitBranches>({
-            // This is an undocumented endpoint to fetch the branches a commit is part of.
-            // There is no equivalent in neither the REST nor the GraphQL API.
-            // The endpoint itself is unlikely to go away, because GitHub uses it to display
-            // the list of branches on the detail page of a commit.
-            url: `https://github.com/${context.repo.owner}/${context.repo.repo}/branch_commits/${original_sha}`,
-            headers: {
-              accept: 'application/json',
-            },
-          })
-        ).data.branches
-          .map(({ branch }) => branch)
-          .filter((branch) => classify(branch).type.includes('development'))
-      } catch (e) {
-        // For some unknown reason a 404 error comes back as 500 without any more details in a GitHub Actions runner.
-        // Ignore these to return a regular error message below.
-        if (!isIgnoredBranchError(e)) throw e
-      }
-      if (!branches?.length)
+      if (
+        !(await shaIsInDevelopmentBranch({
+          github,
+          context,
+          sha: original_sha,
+        }))
+      )
         return {
           sha,
           commit,
