From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] workflows/eval: fix compare job not running
Date: Tue, 12 Aug 2025 08:23:01 +0000
Message-ID: <433033.patch.56022d779d95@nixpkgs.nixlore.dev>
In-Reply-To: <433033@nixpkgs.nixlore.dev>
References: <433033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433033/commits/56022d779d95bf7726b6602ef116fea823baca18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conclusion of the `versions` job propagates from through `eval` to
`compare`, which meant the `compare` job was skipped. No rebuild labels,
no reviewer requests.

Also, we don't want to run eval when `versions` runs, but fails.

(cherry picked from commit 267d5cdf64d05e22e8357a8971c44c94cc872aed)
---
 .github/workflows/eval.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 1ac9c846e6f0..53ad022a559f 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -57,7 +57,7 @@ jobs:
   eval:
     runs-on: ubuntu-24.04-arm
     needs: versions
-    if: ${{ !cancelled() }}
+    if: ${{ !cancelled() && !failure() }}
     strategy:
       fail-fast: false
       matrix:
@@ -197,7 +197,7 @@ jobs:
   compare:
     runs-on: ubuntu-24.04-arm
     needs: [eval]
-    if: needs.eval.outputs.targetRunId
+    if: needs.eval.outputs.targetRunId && !cancelled() && !failure()
     permissions:
       statuses: write
     timeout-minutes: 5
