From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] workflows/bot: retry failed merges
Date: Sat, 11 Oct 2025 22:56:20 +0000
Message-ID: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168/commits/89ace76ff11eebb7b0ab167df5b7b35f6b9629ae
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By not keeping the node_id in the comments resulting from a failed
merge, these merges will be automatically retried.
---
 ci/github-script/merge.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index b08e2b4e2fdc..3c7576d659bb 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -230,6 +230,8 @@ async function handleMerge({
       try {
         body.push(`:heavy_check_mark: ${await merge()} (#306934)`)
       } catch (e) {
+        // Remove the HTML comment with node_id reference to allow retrying this merge on the next run.
+        body.shift()
         body.push(`:x: Merge failed with: ${e} (#371492)`)
       }
     } else {
