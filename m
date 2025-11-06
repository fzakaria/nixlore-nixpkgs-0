From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: fix scheduled bot with older artifacts
Date: Thu, 06 Nov 2025 09:04:06 +0000
Message-ID: <459083.patch.fd33ee0e686d@nixpkgs.nixlore.dev>
In-Reply-To: <459083@nixpkgs.nixlore.dev>
References: <459083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459083/commits/fd33ee0e686ded35b81342b3aea4f49deeff12a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only recently introduced the owners.txt file to the comparison
artifact, so once the bot runs on a schedule it will it older artifacts
very quickly - and then can't find the owners file.

We can fallback to an empty owners list in this case, because an older
artifact also means an older workflow run previously, so this will have
pinged owners already.

(cherry picked from commit c4548e58fb8fd76f6565734b11c74f73ea0c6b07)
---
 ci/github-script/bot.js | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 1b807b30ec7d..c66a91583140 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -375,6 +375,17 @@ module.exports = async ({ github, context, core, dry }) => {
       })
 
       if (!pull_request.draft) {
+        let owners = []
+        try {
+          // TODO: Create owner map similar to maintainer map.
+          owners = (await readFile(`${pull_number}/owners.txt`, 'utf-8')).split(
+            '\n',
+          )
+        } catch (e) {
+          // Older artifacts don't have the owners.txt, yet.
+          if (e.code !== 'ENOENT') throw e
+        }
+
         // We set this label earlier already, but the current PR state can be very different
         // after handleReviewers has requested reviews, so update it in this case to prevent
         // this label from flip-flopping.
@@ -392,10 +403,7 @@ module.exports = async ({ github, context, core, dry }) => {
               await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
             ),
           ).map((id) => parseInt(id)),
-          // TODO: Create owner map similar to maintainer map.
-          owners: (await readFile(`${pull_number}/owners.txt`, 'utf-8')).split(
-            '\n',
-          ),
+          owners,
           getTeamMembers,
           getUser,
         })
