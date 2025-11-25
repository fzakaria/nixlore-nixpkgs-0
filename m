From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "workflows: run smaller jobs on ubuntu-slim"
Date: Tue, 25 Nov 2025 11:05:14 +0000
Message-ID: <464898.patch.508a2cb9e39a@nixpkgs.nixlore.dev>
In-Reply-To: <464898@nixpkgs.nixlore.dev>
References: <464898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464898/commits/508a2cb9e39ae224a3d278c64e3a2e60e1327aef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit 1289456d3ba95d381a8855e128b4e8947db0d310.

The external action we use to merge branches runs in a docker container,
which is not possible with the ubuntu-slim runner.

(cherry picked from commit 48a39281ffda5a741b0b2a4d858f5510fb594648)
---
 .github/workflows/periodic-merge.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
index 32bce047783c..d29f34e643c0 100644
--- a/.github/workflows/periodic-merge.yml
+++ b/.github/workflows/periodic-merge.yml
@@ -21,7 +21,7 @@ defaults:
 
 jobs:
   merge:
-    runs-on: ubuntu-slim
+    runs-on: ubuntu-24.04-arm
     timeout-minutes: 5
     steps:
       # Use a GitHub App to create the PR so that CI gets triggered
