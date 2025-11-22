From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/reviewers: convert all usernames to lowercase (part 2)
Date: Sat, 22 Nov 2025 20:32:50 +0000
Message-ID: <464093.patch.96f7212acc09@nixpkgs.nixlore.dev>
In-Reply-To: <464093@nixpkgs.nixlore.dev>
References: <464093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464093/commits/96f7212acc09d30c1e65af6b34f2e66b00d8249a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: #464046
(cherry picked from commit 25b6c45ef4160dae5da4bef85ad3af2c8723db4e)
---
 ci/github-script/reviewers.js | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 7210a1b60224..b581f3c20755 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -45,7 +45,9 @@ async function handleReviewers({
     ...(await Promise.all(
       maintainers.map(async (id) => (await getUser(id)).login.toLowerCase()),
     )),
-    ...owners.filter((handle) => handle && !handle.includes('/')),
+    ...owners
+      .filter((handle) => handle && !handle.includes('/'))
+      .map((handle) => handle.toLowerCase()),
   ])
   log('reviewers - users', Array.from(users).join(', '))
 
