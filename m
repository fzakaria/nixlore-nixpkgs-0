From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/lint-commits: check for "fixup!" and friends
Date: Wed, 04 Feb 2026 02:03:46 +0000
Message-ID: <486796.patch.192119050233@nixpkgs.nixlore.dev>
In-Reply-To: <486796@nixpkgs.nixlore.dev>
References: <486796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486796/commits/1921190502331e7727737efa29d5049e91468273
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/lint-commits.js | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index 4382300360af..328e1e823fc5 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -150,6 +150,16 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
       failures.add(commit.sha)
     }
 
+    const fixups = ['amend!', 'fixup!', 'squash!']
+    if (fixups.some((s) => firstLine.startsWith(s))) {
+      core.error(
+        `${logMsgStart} was detected as not meeting our guidelines because ` +
+          `it begins with "${fixups.find((s) => firstLine.startsWith(s))}". ` +
+          'Did you forget to run `git rebase -i --autosquash`?',
+      )
+      failures.add(commit.sha)
+    }
+
     if (!failures.has(commit.sha)) {
       core.info(`${logMsgStart} passed our automated checks!`)
     }
