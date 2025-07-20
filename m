From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "ci/github-script/commits: keep formatting for diffs of markdown blocks"
Date: Sun, 20 Jul 2025 19:28:46 +0000
Message-ID: <426995.patch.b10389b2ceb3@nixpkgs.nixlore.dev>
In-Reply-To: <426995@nixpkgs.nixlore.dev>
References: <426995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426995/commits/b10389b2ceb3597072e4ce2f0605ea4949fb4fbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b19798c8b03cc378373aac1a9e01cfdbb5f12305.

It lead to messed up formatting of the diff.

(cherry picked from commit 4a0c2c58a2f3270b36ba6d2a334511b7f5b161ca)
---
 ci/github-script/commits.js | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index d382f0949d36..52bc4bdb4b8c 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -220,14 +220,9 @@ module.exports = async function ({ github, context, core, dry }) {
         }
 
         core.summary.addRaw('<details><summary>Show diff</summary>')
-        core.summary.addCodeBlock(
-          truncated
-            .join('\n')
-            .replace(/&/g, '&amp;')
-            .replace(/</g, '&lt;')
-            .replace(/>/g, '&gt;'),
-          'diff',
-        )
+        core.summary.addRaw('\n\n```diff', true)
+        core.summary.addRaw(truncated.join('\n'), true)
+        core.summary.addRaw('```', true)
         core.summary.addRaw('</details>')
       }
 
