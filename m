From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] workflows/reviewers: remove pull_request trigger
Date: Sun, 17 Aug 2025 20:59:45 +0000
Message-ID: <434555.patch.7f4dd7e2ff0e@nixpkgs.nixlore.dev>
In-Reply-To: <434555@nixpkgs.nixlore.dev>
References: <434555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434555/commits/7f4dd7e2ff0e4be10a549db6241b7fb253ff7b04
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to this file already trigger a run of this workflow via the PR
workflow, we don't need to run this *another* time.
---
 .github/workflows/reviewers.yml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.github/workflows/reviewers.yml b/.github/workflows/reviewers.yml
index 58c201724273..2b1be250469d 100644
--- a/.github/workflows/reviewers.yml
+++ b/.github/workflows/reviewers.yml
@@ -4,9 +4,6 @@
 name: Reviewers
 
 on:
-  pull_request:
-    paths:
-      - .github/workflows/reviewers.yml
   pull_request_target:
     types: [ready_for_review]
   workflow_call:
