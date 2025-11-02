From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ci/github-script/merge: add TODO about second merge method
Date: Sun, 02 Nov 2025 15:46:12 +0000
Message-ID: <457832.patch.0adba5f53915@nixpkgs.nixlore.dev>
In-Reply-To: <457832@nixpkgs.nixlore.dev>
References: <457832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457832/commits/0adba5f53915536aefa704a581b9a75b28661f58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have not observed this merge method being used in practice, yet. Not
in the new bot, not in the old bot. It seems like auto-merge works for
all cases.

(cherry picked from commit 6848f93842ac3def2769c70ab213685c26f7be1e)
---
 ci/github-script/merge.js | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index de3d2b020e8f..40ab02ae09d9 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -180,6 +180,7 @@ async function handleMerge({
       log('Auto Merge failed', e.response.errors[0].message)
     }
 
+    // TODO: Observe whether the below is true and whether manual enqueue is actually needed.
     // Auto-merge doesn't work if the target branch has already run all CI, in which
     // case the PR must be enqueued explicitly.
     // We now have merge queues enabled on all development branches, thus don't need a
