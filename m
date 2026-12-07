From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/github-script/merge: prevent ReDOS via comments
Date: Mon, 07 Dec 2026 18:00:18 +0000
Message-ID: <598854.patch.69a87c7292bf@nixpkgs.nixlore.dev>
In-Reply-To: <598854@nixpkgs.nixlore.dev>
References: <598854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598854/commits/69a87c7292bf2934d3eead4bd8816acc45a747c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned in Anthropic's report no. ANT-2026-R9D95FGT.

(cherry picked from commit 6fa2b20782a106b15872cadaa1360fc80885b937)
---
 ci/github-script/merge.ts | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/merge.ts b/ci/github-script/merge.ts
index 5b3f1e741c9b..e4bbeceaf3d6 100644
--- a/ci/github-script/merge.ts
+++ b/ci/github-script/merge.ts
@@ -174,8 +174,17 @@ function runChecklist({
 // The merge command must be on a separate line and not within codeblocks or html comments.
 // Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
 // blocks that are not indented, because the later regex wouldn't match those anyway.
-function hasMergeCommand(body: string | null | undefined) {
-  return (body ?? '')
+function hasMergeCommand(
+  body: string | null | undefined,
+): RegExpMatchArray | null {
+  body = body ?? ''
+
+  // Prevent ReDOS by only testing bodies that are a semi-reasonable length.
+  // Comments containing more than 50k characters probably don't contain a
+  // merge command, and if they do, the user can put the command in its own comment instead.
+  if (body.length > 50_000) return null
+
+  return body
     .replace(/<!--.*?-->/gms, '')
     .replace(/(^`{3,})[^`].*?\1/gms, '')
     .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/im)
