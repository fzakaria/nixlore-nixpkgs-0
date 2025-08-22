From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/commits: fix logging no-cherry-pick message
Date: Fri, 22 Aug 2025 07:19:38 +0000
Message-ID: <435801.patch.2257beb1d0a1@nixpkgs.nixlore.dev>
In-Reply-To: <435801@nixpkgs.nixlore.dev>
References: <435801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435801/commits/2257beb1d0a13f14b8965122b20eb933617a5fa3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has severity "important", which is not a `core` function. Falling
back to `core.info` for all unknown values now.
---
 ci/github-script/commits.js | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 2e44de487b55..1391779e79ff 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -169,7 +169,16 @@ module.exports = async ({ github, context, core, dry }) => {
       core.startGroup(`Commit ${sha}`)
       core.info(`Author: ${commit.author.name} ${commit.author.email}`)
       core.info(`Date: ${new Date(commit.author.date)}`)
-      core[severity](message)
+      switch (severity) {
+        case 'error':
+          core.error(message)
+          break
+        case 'warning':
+          core.warning(message)
+          break
+        default:
+          core.info(message)
+      }
       core.endGroup()
       if (colored_diff) core.info(colored_diff)
     })
