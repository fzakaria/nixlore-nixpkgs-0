From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: remove obsolete code
Date: Fri, 04 Dec 2026 17:18:58 +0000
Message-ID: <597572.patch.5757b8e38af2@nixpkgs.nixlore.dev>
In-Reply-To: <597572@nixpkgs.nixlore.dev>
References: <597572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597572/commits/5757b8e38af251143543d505c379a0a454268f4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a 404 error now.

Fixes https://github.com/NixOS/nixpkgs/actions/runs/47380194675

(cherry picked from commit 6801022434765cd05160904b2f4a94a96233aa5b)
---
 ci/github-script/bot.ts | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/ci/github-script/bot.ts b/ci/github-script/bot.ts
index 729bcb83abc5..b4b4a2b7aa31 100644
--- a/ci/github-script/bot.ts
+++ b/ci/github-script/bot.ts
@@ -351,19 +351,7 @@ export default async ({
           exclude_pull_requests: true,
           head_sha: pull_request.head.sha,
         })
-      ).data.workflow_runs[0] ??
-      // TODO: Remove this after 2026-02-01, at which point all pr.yml artifacts will have expired.
-      (
-        await github.rest.actions.listWorkflowRuns({
-          ...context.repo,
-          // In older PRs, we need pr.yml instead of pull-request-target.yml.
-          workflow_id: 'pr.yml',
-          event: 'pull_request_target',
-          exclude_pull_requests: true,
-          head_sha: pull_request.head.sha,
-        })
-      ).data.workflow_runs[0] ??
-      {}
+      ).data.workflow_runs[0] ?? {}
 
     // Newer PRs might not have run Eval to completion, yet.
     // Older PRs might not have an eval.yml workflow, yet.
