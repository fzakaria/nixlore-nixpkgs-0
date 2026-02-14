From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/lint-commits: check for "fixup!" and friends
Date: Sat, 14 Feb 2026 19:00:00 +0000
Message-ID: <490470.patch.433440b6a618@nixpkgs.nixlore.dev>
In-Reply-To: <490470@nixpkgs.nixlore.dev>
References: <490470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490470/commits/433440b6a6187325c382c727583b26faddb666d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1921190502331e7727737efa29d5049e91468273)
---
 ci/github-script/lint-commits.js | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index a4b0305fc6d9..21d709cadcbe 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -152,6 +152,16 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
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
