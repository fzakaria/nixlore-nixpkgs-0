From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script/bot: label pull requests with Assisted-by as AI
Date: Fri, 17 Jul 2026 03:19:01 +0000
Message-ID: <542801.patch.679e5b97cd78@nixpkgs.nixlore.dev>
In-Reply-To: <542801@nixpkgs.nixlore.dev>
References: <542801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542801/commits/679e5b97cd784e875f523b3f405a27cfcf779cb4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed in AGENTS.md debate PR

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 ci/github-script/bot.js | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 8e0043d5505c..751e57b1c974 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -395,6 +395,14 @@ module.exports = async ({ github, context, core, dry }) => {
         pull_number,
         per_page: 100,
       })
+
+      // label commits with the label ai-assisted if they
+      // indicate they used AI
+      const assistedByPattern = /Assisted-by: (?!nix-init)/im
+      evalLabels['ai-assisted'] = prCommits.some((c) =>
+        assistedByPattern.test(c.commit.message),
+      )
+
       const commitSubjects = prCommits.map(
         (c) => c.commit.message.split('\n')[0],
       )
