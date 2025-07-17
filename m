From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ci/github-script/commits: fix job_url
Date: Thu, 17 Jul 2025 10:12:48 +0000
Message-ID: <426053.patch.6d867d1b0ccb@nixpkgs.nixlore.dev>
In-Reply-To: <426053@nixpkgs.nixlore.dev>
References: <426053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426053/commits/6d867d1b0ccba9457f37b3cf55107d28f2cba111
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke when we moved the check-cherry-picks workflow into the bigger
PR workflow. At this time, the "workflow run" became the whole PR
workflow, which includes many more than just 1 job, thus the assumption
in `jobs[0]` doesn't hold anymore.

(cherry picked from commit c4496912fdeaa0255c13250ad0ab7996e9498b7a)
---
 ci/github-script/commits.js | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 5d0a904bdf55..d382f0949d36 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -13,11 +13,12 @@ module.exports = async function ({ github, context, core, dry }) {
     const job_url =
       context.runId &&
       (
-        await github.rest.actions.listJobsForWorkflowRun({
+        await github.paginate(github.rest.actions.listJobsForWorkflowRun, {
           ...context.repo,
           run_id: context.runId,
+          per_page: 100,
         })
-      ).data.jobs[0].html_url +
+      ).find(({ name }) => name == 'Check / cherry-pick').html_url +
         '?pr=' +
         pull_number
 
