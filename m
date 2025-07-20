From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/commits: harden code block rendering
Date: Sun, 20 Jul 2025 19:28:47 +0000
Message-ID: <426995.patch.d68bf37d6357@nixpkgs.nixlore.dev>
In-Reply-To: <426995@nixpkgs.nixlore.dev>
References: <426995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426995/commits/d68bf37d635714b0d95994d04c2a9601e6f55aee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid rendering issues when diffing a markdown file with these
markers in context, just increase the markers length.

(cherry picked from commit 524a47b2b4e82ca0086c997de303b404f7cba51e)
---
 ci/github-script/commits.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 52bc4bdb4b8c..e5553c59ce7f 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -220,9 +220,9 @@ module.exports = async function ({ github, context, core, dry }) {
         }
 
         core.summary.addRaw('<details><summary>Show diff</summary>')
-        core.summary.addRaw('\n\n```diff', true)
+        core.summary.addRaw('\n\n``````````diff', true)
         core.summary.addRaw(truncated.join('\n'), true)
-        core.summary.addRaw('```', true)
+        core.summary.addRaw('``````````', true)
         core.summary.addRaw('</details>')
       }
 
