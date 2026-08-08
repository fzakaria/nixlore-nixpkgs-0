From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script: fix types for context
Date: Sat, 08 Aug 2026 13:39:57 +0000
Message-ID: <550486.patch.0ba79fd3213b@nixpkgs.nixlore.dev>
In-Reply-To: <550486@nixpkgs.nixlore.dev>
References: <550486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550486/commits/0ba79fd3213b4d61936f1013821d443325f7273e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f746c52b2399648018ad1abd0ae079e0733406e7)
---
 ci/github-script/check-target-branch.js | 2 +-
 ci/github-script/manual-file-edits.js   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index 78d2b7bb9b7e..17b857e55697 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -12,7 +12,7 @@ const reviewKey = 'check-target-branch'
 /**
  * @param {{
  *  github: InstanceType<import('@actions/github/lib/utils').GitHub>,
- *  context: import('@actions/github/lib/context').Context
+ *  context: typeof import('@actions/github').context
  *  core: import('@actions/core')
  *  dry: boolean
  * }} CheckTargetBranchProps
diff --git a/ci/github-script/manual-file-edits.js b/ci/github-script/manual-file-edits.js
index 2f8d5caeb528..625979c35cc1 100644
--- a/ci/github-script/manual-file-edits.js
+++ b/ci/github-script/manual-file-edits.js
@@ -5,7 +5,7 @@ const { getCommitDetailsForPR } = require('./get-pr-commit-details')
 /**
  * @param {{
  *  github: InstanceType<import('@actions/github/lib/utils').GitHub>,
- *  context: import('@actions/github/lib/context').Context,
+ *  context: typeof import('@actions/github').context,
  *  core: import('@actions/core'),
  *  repoPath?: string,
  *  dry: boolean,
