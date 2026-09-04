From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot.js: make llm-assisted label sticky
Date: Fri, 04 Sep 2026 03:29:40 +0000
Message-ID: <559739.patch.9686621d1b8e@nixpkgs.nixlore.dev>
In-Reply-To: <559739@nixpkgs.nixlore.dev>
References: <559739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559739/commits/9686621d1b8e00ecd3000e7a79165ac006f06529
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By popular demand, this patch lets folks manually label PRs with the
label and make it stick, even if auto-labeler wouldn't label it itself
(presumably because the author didn't mark their commits according to
automation policy).

Assisted-by: Codex gpt-5.6-sol medium
---
 ci/github-script/bot.js | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 755b1f71dfdc..4a0f7d0fcfcd 100644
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
