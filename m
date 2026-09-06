From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot.js: make llm-assisted label sticky
Date: Sun, 06 Sep 2026 15:57:13 +0000
Message-ID: <560586.patch.0595c34a8b04@nixpkgs.nixlore.dev>
In-Reply-To: <560586@nixpkgs.nixlore.dev>
References: <560586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560586/commits/0595c34a8b041b360a405a032cc5745051c2ee8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By popular demand, this patch lets folks manually label PRs with the
label and make it stick, even if auto-labeler wouldn't label it itself
(presumably because the author didn't mark their commits according to
automation policy).

Assisted-by: Codex gpt-5.6-sol medium
(cherry picked from commit 9686621d1b8e00ecd3000e7a79165ac006f06529)
---
 ci/github-script/bot.js | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index c1fba12c00c4..e262a7082cc5 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -397,11 +397,11 @@ export default async ({ github, context, core, dry }) => {
         per_page: 100,
       })
 
-      // label llm-assisted PRs accordingly
+      // label llm-assisted PRs accordingly, retaining it if manually set
       const assistedByPattern = /Assisted-by: (?!nix-init)/i
-      evalLabels['llm-assisted'] = prCommits.some((c) =>
-        assistedByPattern.test(c.commit.message),
-      )
+      if (prCommits.some((c) => assistedByPattern.test(c.commit.message))) {
+        evalLabels['llm-assisted'] = true
+      }
 
       const commitSubjects = prCommits.map(
         (c) => c.commit.message.split('\n')[0],
