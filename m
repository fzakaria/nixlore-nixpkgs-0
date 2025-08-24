From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workflows/{merge-group,pr}: avoid posting "no PR failures" for pull_request trigger
Date: Sun, 24 Aug 2025 19:11:30 +0000
Message-ID: <436551.patch.fc237c6b07df@nixpkgs.nixlore.dev>
In-Reply-To: <436551@nixpkgs.nixlore.dev>
References: <436551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436551/commits/fc237c6b07dff0804a9c2d300b3477f60148c17f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The required status checks should depend on exactly one workflow,
triggered via pull_request_target or merge_group. Anything that is
triggered by pull_request is for testing purposes of the workflows
themselves only.

(cherry picked from commit 5ff32763b23369e3e1c06d3728e71a7bace4e0e3)
---
 .github/workflows/merge-group.yml | 1 +
 .github/workflows/pr.yml          | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index e7404d5a6975..9af5cf0ebb71 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -29,6 +29,7 @@ jobs:
   # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
   # It "needs" all the jobs that should block the Merge Queue.
   unlock:
+    if: github.event_name != 'pull_request'
     # Modify this list to add or remove jobs from required status checks.
     needs:
       - lint
diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index b280e7c4dd35..936a9173e7c4 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -122,6 +122,7 @@ jobs:
   # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
   # It "needs" all the jobs that should block merging a PR.
   unlock:
+    if: github.event_name != 'pull_request'
     # Modify this list to add or remove jobs from required status checks.
     needs:
       - check
