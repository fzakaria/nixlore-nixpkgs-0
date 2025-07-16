From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ci/github-script/commits: keep formatting for diffs of markdown blocks
Date: Wed, 16 Jul 2025 13:41:52 +0000
Message-ID: <425789.patch.b19798c8b03c@nixpkgs.nixlore.dev>
In-Reply-To: <425789@nixpkgs.nixlore.dev>
References: <425789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789/commits/b19798c8b03cc378373aac1a9e01cfdbb5f12305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when the diff contained a context line with ```, this would
end the code block and entirely break the markdown rendering.

Now we use the html code blocks provided by `core.summary` and properly
escape the content, so that it never escapes via html tags.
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
 
