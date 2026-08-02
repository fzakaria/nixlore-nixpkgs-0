From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/get-pr-commit-details: output file list for merge commits
Date: Sun, 02 Aug 2026 05:04:50 +0000
Message-ID: <548323.patch.ce0410faf3df@nixpkgs.nixlore.dev>
In-Reply-To: <548323@nixpkgs.nixlore.dev>
References: <548323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548323/commits/ce0410faf3df90534b3d844073217b645d7105c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug that was originally found by Claude and reported to the NixOS
security team by Anthropic as a security issue.

Previously, the file list was never output for merge commits.

This could have allowed someone who buried an edit to a file that shouldn't be
edited manually in a merge commit to not trigger the check.

It isn't a security issue, though, because the manual-file-edits check is not
a security boundary (just a friendly reminder to committers).

Anthropic report ID: ANT-2026-223Q3FSE

(cherry picked from commit e7804286db15fd0b296b58e64ed3f181a03f4b44)
---
 ci/github-script/get-pr-commit-details.js | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
index b268e7cf6202..5841bb8177eb 100644
--- a/ci/github-script/get-pr-commit-details.js
+++ b/ci/github-script/get-pr-commit-details.js
@@ -84,6 +84,7 @@ async function getCommitDetailsForPR({ core, pr, repoPath }) {
             'log',
             '--format=%s\t%aN\t%aE\t%cN\t%cE',
             '--name-only',
+            '-m',
             '-1',
             sha,
           ],
