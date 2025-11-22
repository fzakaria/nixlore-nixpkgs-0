From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ci/github-script/bot: skip expired artifacts
Date: Sat, 22 Nov 2025 20:23:14 +0000
Message-ID: <464088.patch.7735cad3368c@nixpkgs.nixlore.dev>
In-Reply-To: <464088@nixpkgs.nixlore.dev>
References: <464088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464088/commits/7735cad3368c476e9fc8621ed07ace381471f80f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should prevent "Unhandled error: HttpError: Artifact has expired", as was
present in e.g. https://github.com/NixOS/nixpkgs/actions/runs/19594659032.

(cherry picked from commit ce3d5505568c2b8cc6a0d05b908bdf1be302a1dd)
---
 ci/github-script/bot.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index d14096add651..feab0629527b 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -46,7 +46,7 @@ module.exports = async ({ github, context, core, dry }) => {
           name: 'maintainers',
         })
       ).data.artifacts[0]
-      if (!artifact) continue
+      if (!artifact || artifact.expired) continue
 
       await artifactClient.downloadArtifact(artifact.id, {
         findBy: {
