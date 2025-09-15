From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/labels: don't add stale if issue was mentioned
Date: Mon, 15 Sep 2025 10:41:13 +0000
Message-ID: <443118.patch.6024fc698791@nixpkgs.nixlore.dev>
In-Reply-To: <443118@nixpkgs.nixlore.dev>
References: <443118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443118/commits/6024fc6987919771dc420dbeb7a05c83362f711d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit 4c6b9993e64224ffef6d2ed4629b4ba342db5a41)
---
 ci/github-script/labels.js | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
index 467d3b1f0ba7..801380aad54f 100644
--- a/ci/github-script/labels.js
+++ b/ci/github-script/labels.js
@@ -263,6 +263,9 @@ module.exports = async ({ github, context, core, dry }) => {
               'assigned',
               'commented', // uses updated_at, because that could be > created_at
               'committed', // uses committer.date
+              ...(item.labels.some(({ name }) => name === '5.scope: tracking')
+                ? ['cross-referenced']
+                : []),
               'head_ref_force_pushed',
               'milestoned',
               'pinned',
