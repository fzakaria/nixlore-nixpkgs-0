From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ci/github-script/commits: declare loop variable
Date: Sun, 01 Feb 2026 05:29:41 +0000
Message-ID: <485846.patch.01aa2c3460c8@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/01aa2c3460c8d8c8983baf582887dc4868bd6cd5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The for-of loop was using an undeclared variable 'line', which would
create an implicit global. Add const declaration. Found by TypeScript.
---
 ci/github-script/commits.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index de23fb1f5572..973ff994177f 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -286,7 +286,7 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
         // that's too long. We think this is unlikely to happen, and so don't deal with it explicitly.
         const truncated = []
         let total_length = 0
-        for (line of diff) {
+        for (const line of diff) {
           total_length += line.length
           if (total_length > 10000) {
             truncated.push('', '[...truncated...]')
