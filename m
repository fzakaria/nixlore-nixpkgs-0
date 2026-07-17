From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: label llm-assisted PRs accordingly
Date: Fri, 17 Jul 2026 23:52:14 +0000
Message-ID: <543088.patch.67b5fde37b9a@nixpkgs.nixlore.dev>
In-Reply-To: <543088@nixpkgs.nixlore.dev>
References: <543088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543088/commits/67b5fde37b9a3427c86ebbe87b9c8d12e8244f17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed in AGENTS.md debate PR

Assisted by https://regex101.com/, my brain, and love for humanity and free software

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 7eb5f481468cdd1f3bf5a84b43b0c059ee2c3fac)
---
 ci/github-script/bot.js | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 8e0043d5505c..684e3e33179a 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -395,6 +395,13 @@ module.exports = async ({ github, context, core, dry }) => {
         pull_number,
         per_page: 100,
       })
+
+      // label llm-assisted PRs accordingly
+      const assistedByPattern = /Assisted-by: (?!nix-init)/i
+      evalLabels['llm-assisted'] = prCommits.some((c) =>
+        assistedByPattern.test(c.commit.message),
+      )
+
       const commitSubjects = prCommits.map(
         (c) => c.commit.message.split('\n')[0],
       )
