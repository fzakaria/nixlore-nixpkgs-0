From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/reviewers: convert all usernames to lowercase (part 2)
Date: Sat, 22 Nov 2025 20:25:37 +0000
Message-ID: <464090.patch.25b6c45ef416@nixpkgs.nixlore.dev>
In-Reply-To: <464090@nixpkgs.nixlore.dev>
References: <464090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464090/commits/25b6c45ef4160dae5da4bef85ad3af2c8723db4e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: #464046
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
 
