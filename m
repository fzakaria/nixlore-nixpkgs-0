From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/github-script/bot: log author of pull request
Date: Sat, 22 Nov 2025 20:08:32 +0000
Message-ID: <464086.patch.89b28eb26c36@nixpkgs.nixlore.dev>
In-Reply-To: <464086@nixpkgs.nixlore.dev>
References: <464086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464086/commits/89b28eb26c366a39adc130452b1db18edf1bcdf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should help debug "Review cannot be requested from pull request author."
in https://github.com/NixOS/nixpkgs/actions/runs/19591357890/job/56110301046#step:6:4726.

(cherry picked from commit 040aeda1e718341d559cdacccbf9c6178f78ddc5)
---
 ci/github-script/bot.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index feab0629527b..7d279c42c46e 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -152,6 +152,8 @@ module.exports = async ({ github, context, core, dry }) => {
       })
     ).data
 
+    log('author', pull_request.user?.login)
+
     const maintainers = await getMaintainerMap(pull_request.base.ref)
 
     const merge_bot_eligible = await handleMerge({
