From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: ignore case when checking for merge bot comment
Date: Sat, 06 Jun 2026 19:20:37 +0000
Message-ID: <528915.patch.186fef9d5e74@nixpkgs.nixlore.dev>
In-Reply-To: <528915@nixpkgs.nixlore.dev>
References: <528915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528915/commits/186fef9d5e74330ccb5a3338583c777c51c34785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41876c6de2b81674f9ca4318288cd76ae1a47954)
---
 ci/github-script/merge.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index fe4f90ff3baa..ee861e21187d 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -97,7 +97,7 @@ function hasMergeCommand(body) {
   return (body ?? '')
     .replace(/<!--.*?-->/gms, '')
     .replace(/(^`{3,})[^`].*?\1/gms, '')
-    .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/m)
+    .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/im)
 }
 
 async function handleMergeComment({ github, body, node_id, reaction }) {
