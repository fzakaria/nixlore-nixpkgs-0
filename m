From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ci/github-script/commits: keep formatting for diffs of markdown blocks
Date: Thu, 17 Jul 2025 10:12:46 +0000
Message-ID: <426053.patch.e2ac5f530c66@nixpkgs.nixlore.dev>
In-Reply-To: <426053@nixpkgs.nixlore.dev>
References: <426053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426053/commits/e2ac5f530c666eb9927a6d4b799363a4de2e713c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when the diff contained a context line with ```, this would
end the code block and entirely break the markdown rendering.

Now we use the html code blocks provided by `core.summary` and properly
escape the content, so that it never escapes via html tags.

(cherry picked from commit b19798c8b03cc378373aac1a9e01cfdbb5f12305)
---
 ci/github-script/commits.js | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 7a3290faba42..7ed5f94db003 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -179,9 +179,14 @@ module.exports = async function ({ github, context, core }) {
         }
 
         core.summary.addRaw('<details><summary>Show diff</summary>')
-        core.summary.addRaw('\n\n```diff', true)
-        core.summary.addRaw(truncated.join('\n'), true)
-        core.summary.addRaw('```', true)
+        core.summary.addCodeBlock(
+          truncated
+            .join('\n')
+            .replace(/&/g, '&amp;')
+            .replace(/</g, '&lt;')
+            .replace(/>/g, '&gt;'),
+          'diff',
+        )
         core.summary.addRaw('</details>')
       }
 
