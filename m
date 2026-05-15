From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/prepare: fix review dismissals
Date: Fri, 15 May 2026 23:31:55 +0000
Message-ID: <520655.patch.104b87317bdc@nixpkgs.nixlore.dev>
In-Reply-To: <520655@nixpkgs.nixlore.dev>
References: <520655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520655/commits/104b87317bdc94ede0089a24e7a06e5ea37d0a78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke this in https://github.com/NixOS/nixpkgs/commit/1c3e1495465d571229801c334e4d6b25a1d1998e#diff-9baa1b84a40210e20622eeb04bea6db28ef3ff90dea79aa54ba9d1e27c150b21.

See #520239 for an example of this not working.

(cherry picked from commit c642405dbe929fd27d7dcf38515c13c15973cbda)
---
 ci/github-script/prepare.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index d4d69eb71692..7543374dfaa6 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -181,9 +181,9 @@ module.exports = async ({ github, context, core, dry }) => {
           event: 'REQUEST_CHANGES',
           reviewKey,
         })
+      } else {
+        await dismissReviews({ github, context, core, dry, reviewKey })
       }
-    } else {
-      await dismissReviews({ github, context, core, dry, reviewKey })
     }
 
     let mergedSha, targetSha
