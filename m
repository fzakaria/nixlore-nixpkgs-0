From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: don't consider draft PRs eligible for merge bot
Date: Sat, 14 Mar 2026 15:10:35 +0000
Message-ID: <499846.patch.8c720affeb85@nixpkgs.nixlore.dev>
In-Reply-To: <499846@nixpkgs.nixlore.dev>
References: <499846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499846/commits/8c720affeb8545cf9c4de371d4ec10530d4fe01c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #499676
---
 ci/github-script/merge.js | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 964201bc3d9e..bf6b25b52759 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -56,6 +56,7 @@ function runChecklist({
       'Opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).':
         pull_request.user.login === 'r-ryantm',
     },
+    'PR is not a draft': !pull_request.draft,
   }
 
   if (user) {
