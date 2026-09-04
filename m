From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: log pagination cursor
Date: Fri, 04 Sep 2026 20:52:22 +0000
Message-ID: <560006.patch.31d557fd6cbb@nixpkgs.nixlore.dev>
In-Reply-To: <560006@nixpkgs.nixlore.dev>
References: <560006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560006/commits/31d557fd6cbb3354085645d1d0afb0e60086abec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to change, even when it should.

I suspect this is related to the rate limit errors.

(cherry picked from commit 8cc85b1852f83243173cca8dc080645bb280c3c2)
---
 ci/github-script/bot.js | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 755b1f71dfdc..8748bc980c80 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -794,6 +794,7 @@ export default async ({ github, context, core, dry }) => {
         } else {
           // No stats.artifacts++, because this does not allow passing a custom token.
           // Thus, the upload will not happen with the app token, but the default github.token.
+          core.info(`pagination-cursor: ${cursor}`)
           await artifactClient.uploadArtifact(
             'pagination-cursor',
             [uploadPath],
@@ -803,6 +804,8 @@ export default async ({ github, context, core, dry }) => {
             },
           )
         }
+      } else {
+        core.info('pagination-cursor: <n/a>')
       }
 
       // Some items might be in both search results, so filtering out duplicates as well.
