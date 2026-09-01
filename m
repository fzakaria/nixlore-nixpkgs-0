From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/commits.js: unbreak
Date: Tue, 01 Sep 2026 23:28:53 +0000
Message-ID: <558938.patch.375b60d66bee@nixpkgs.nixlore.dev>
In-Reply-To: <558938@nixpkgs.nixlore.dev>
References: <558938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558938/commits/375b60d66bee94ebaaab9dfdc914da46165d899d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This succeeded before the ESM conversion because we weren't in strict mode
(and therefore `line` was added to the global scope).

ES Modules run in strict mode by default, so this is a `ReferenceError` now.

TypeScript would have caught this! I will keep working on converting to it.
---
 ci/github-script/commits.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index f0d5da6c20ed..5a0d46995920 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -290,7 +290,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
         // that's too long. We think this is unlikely to happen, and so don't deal with it explicitly.
         const truncated = []
         let total_length = 0
-        for (line of diff) {
+        for (const line of diff) {
           total_length += line.length
           if (total_length > 10000) {
             truncated.push('', '[...truncated...]')
