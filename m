From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wprkflows/bot: increase frequency to every 5 minutes
Date: Tue, 04 Nov 2025 15:43:38 +0000
Message-ID: <458511.patch.61d278da3893@nixpkgs.nixlore.dev>
In-Reply-To: <458511@nixpkgs.nixlore.dev>
References: <458511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458511/commits/61d278da38939fcd91b3efa9ec2c1f1eacb50d63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes reactions to merge comments and all the labeling a bit
quicker. Lower the number of backlog items to process per run
accordingly, so that we don't really need more API requests for it.

(cherry picked from commit 1197fe48da1d45506a3e95702ce5fb6437368598)
---
 .github/workflows/bot.yml | 4 +++-
 ci/github-script/bot.js   | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
index beb79b82c941..b60e9d5c2ed6 100644
--- a/.github/workflows/bot.yml
+++ b/.github/workflows/bot.yml
@@ -7,7 +7,9 @@ name: Bot
 
 on:
   schedule:
-    - cron: '05,15,25,35,45,55 * * * *'
+    # Run every 5m
+    # i.e., at each of the listed minutes, every hour
+    - cron: '02,07,12,17,22,27,32,37,42,47,52,57 * * * *'
   workflow_call:
     inputs:
       headBranch:
diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index fd5d4fa6df31..783d59ab51f4 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -587,7 +587,7 @@ module.exports = async ({ github, context, core, dry }) => {
         state: 'open',
         sort: 'created',
         direction: 'asc',
-        per_page: 100,
+        per_page: 50,
         after: cursor,
       })
 
