From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ci: Fix team review requests from the bot
Date: Mon, 09 Feb 2026 10:41:44 +0000
Message-ID: <488690.patch.4d1ff1e51ba6@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/4d1ff1e51ba625d82ff7770d2ff93d883abde1c1
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/actions/runs/21782693200/job/62849125010
(cherry picked from commit 55faf59a25df1209b5dfd56dc0076bd275918784)
---
 ci/github-script/bot.js | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 76055a3c2d4c..b360d54347f0 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -12,6 +12,12 @@ module.exports = async ({ github, context, core, dry }) => {
   // Detect if running in a fork (not NixOS/nixpkgs)
   const isFork = context.repo.owner !== 'NixOS'
 
+  const orgId = (
+    await github.rest.orgs.get({
+      org: context.repo.owner,
+    })
+  ).data.id
+
   async function downloadMaintainerMap(branch) {
     let run
 
@@ -168,8 +174,7 @@ module.exports = async ({ github, context, core, dry }) => {
         .request({
           method: 'GET',
           url: '/organizations/{orgId}/team/{id}',
-          // TODO: Make this work without pull_requests payloads
-          orgId: context.payload.pull_request.base.user.id,
+          orgId,
           id,
         })
         .then((resp) => resp.data)
