From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "{ci,workflows}: allow multiple blocking reviews"
Date: Sun, 03 May 2026 22:14:55 +0000
Message-ID: <516161.c4367305538@nixpkgs.nixlore.dev>
In-Reply-To: <516161@nixpkgs.nixlore.dev>
References: <516161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516161#issuecomment-4367305538
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
% git range-diff 636fc13366919d6441b26a14ed7a4395e835e0b1~1..636fc13366919d6441b26a14ed7a4395e835e0b1 HEAD~1..HEAD -p
1:  636fc1336691 ! 1:  1c3e1495465d {ci,workflows}: allow multiple blocking reviews
@@ Metadata
  Author: Michael Daniels <mdaniels5757@gmail.com>

  ## Commit message ##
-    {ci,workflows}: allow multiple blocking reviews
+    Reapply {ci,workflows}: allow multiple blocking reviews"
+
+    A couple of bugfixes, but the problem was that the apps weren't installed.

  ## .github/workflows/check.yml ##
  @@ .github/workflows/check.yml: on:
@@ .github/workflows/check.yml: jobs:
        - name: Install dependencies
          run: npm install bottleneck@2.19.5

-+      # It's fine to reuse this app in the 'pull-request-target / prepare' job,
-+      # because that job has to run before this one.
  +      - uses: actions/create-github-app-token@1b10c78c7865c340bc4f6099eb2f838309f1e8c3 # v3.1.1
  +        if: github.event_name != 'pull_request' && vars.NIXPKGS_COMMIT_CHECK_CLIENT_ID
  +        id: app-token
@@ .github/workflows/eval.yml: jobs:
  +          private-key: ${{ secrets.NIXPKGS_BRANCH_CHECK_APP_PRIVATE_KEY }}
  +          permission-pull-requests: write
  +
++      # It's fine to reuse this app in the 'pull-request-target / prepare' job,
++      # because that job has to run before this one.
        - name: Request changes if PR is against an inappropriate branch
          if: ${{ github.event_name == 'pull_request_target' }}
          uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
@@ .github/workflows/pull-request-target.yml: on:
        NIXPKGS_CI_APP_PRIVATE_KEY:
          required: true
  +      NIXPKGS_BRANCH_CHECK_APP_PRIVATE_KEY:
-+        required: false
++        required: true
  +      NIXPKGS_COMMIT_CHECK_APP_PRIVATE_KEY:
-+        required: false
++        required: true
  +      NIXPKGS_MANUAL_EDIT_CHECK_APP_PRIVATE_KEY:
-+        required: false
++        required: true

  concurrency:
    group: pr-${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.run_id }}
@@ .github/workflows/pull-request-target.yml: jobs:
            sparse-checkout: |
              ci/github-script
  +
-+      # It's fine to reuse this app in the 'check / commits' job,
++      # It's fine to reuse this app in the 'eval / compare' job,
  +      # because this job has to run before that one.
  +      - uses: actions/create-github-app-token@1b10c78c7865c340bc4f6099eb2f838309f1e8c3 # v3.1.1
-+        if: vars.NIXPKGS_COMMIT_CHECK_CLIENT_ID
++        if: vars.NIXPKGS_BRANCH_CHECK_CLIENT_ID
  +        id: app-token
  +        with:
-+          client-id: ${{ vars.NIXPKGS_COMMIT_CHECK_CLIENT_ID }}
-+          private-key: ${{ secrets.NIXPKGS_COMMIT_CHECK_APP_PRIVATE_KEY }}
++          client-id: ${{ vars.NIXPKGS_BRANCH_CHECK_CLIENT_ID }}
++          private-key: ${{ secrets.NIXPKGS_BRANCH_CHECK_APP_PRIVATE_KEY }}
  +          permission-pull-requests: write
  +
        - id: prepare
          uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
          with:
++          github-token: ${{ steps.app-token.outputs.token || github.token }}
+           retries: 10
+           # The default for this includes code 422, which happens regularly for us when comparing commits:
+           #   422 - Server Error: Sorry, this diff is taking too long to generate.
  @@ .github/workflows/pull-request-target.yml: jobs:
      permissions:
        # cherry-picks
@@ .github/workflows/pull-request-target.yml: jobs:
        artifact-prefix: ${{ inputs.artifact-prefix }}
        mergedSha: ${{ needs.prepare.outputs.mergedSha }}

+ ## .github/workflows/test.yml ##
+@@ .github/workflows/test.yml: jobs:
+       statuses: write # unused on pull_request, required by PR workflow
+     secrets:
+       NIXPKGS_CI_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
++      NIXPKGS_BRANCH_CHECK_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_BRANCH_CHECK_APP_PRIVATE_KEY }}
++      NIXPKGS_COMMIT_CHECK_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_COMMIT_CHECK_APP_PRIVATE_KEY }}
++      NIXPKGS_MANUAL_EDIT_CHECK_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_MANUAL_EDIT_CHECK_APP_PRIVATE_KEY }}
+     with:
+       artifact-prefix: pr-
+
  ## ci/github-script/check-target-branch.js ##
  @@ ci/github-script/check-target-branch.js: async function checkTargetBranch({ github, context, core, dry }) {
        core,
```
