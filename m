From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: don't consider draft PRs eligible for merge bot
Date: Sat, 14 Mar 2026 21:19:56 +0000
Message-ID: <499924.patch.00812638b394@nixpkgs.nixlore.dev>
In-Reply-To: <499924@nixpkgs.nixlore.dev>
References: <499924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499924/commits/00812638b394f808b66a29544d819413bc3bf70d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #499676

(cherry picked from commit 8c720affeb8545cf9c4de371d4ec10530d4fe01c)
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
