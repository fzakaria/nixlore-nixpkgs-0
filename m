From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: Node 24 is now the default
Date: Wed, 22 Jul 2026 00:17:18 +0000
Message-ID: <544383.patch.8b89f1d0b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <544383@nixpkgs.nixlore.dev>
References: <544383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544383/commits/8b89f1d0b0ca7515726a0bd8e9067cc6b7afc251
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/

Says they updated the migration date to 2026-06-16.

(cherry picked from commit 932270519081734b059d3757db0e3dfaffdbeeb6)
---
 .github/workflows/bot.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
index 769336be3c98..ed2046922d63 100644
--- a/.github/workflows/bot.yml
+++ b/.github/workflows/bot.yml
@@ -41,10 +41,6 @@ jobs:
   run:
     runs-on: ubuntu-slim
     if: github.event_name != 'schedule' || github.repository_owner == 'NixOS'
-    env:
-      # TODO: Remove after 2026-03-04, when Node 24 becomes the default.
-      # https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/
-      FORCE_JAVASCRIPT_ACTIONS_TO_NODE24: "true"
     steps:
       - uses: actions/checkout@df4cb1c069e1874edd31b4311f1884172cec0e10 # v6.0.3
         with:
