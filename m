From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: clarify maintainership is based on target branch
Date: Sat, 25 Apr 2026 22:01:19 +0000
Message-ID: <513490.patch.797719cbd521@nixpkgs.nixlore.dev>
In-Reply-To: <513490@nixpkgs.nixlore.dev>
References: <513490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513490/commits/797719cbd52150b75547c8d99214a51f137e5701
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf5b890773402d4fc14a9664191b7207e9f36897)
---
 ci/github-script/merge.js | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index bf6b25b52759..fe4f90ff3baa 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -66,8 +66,9 @@ function runChecklist({
     if (allByName) {
       // We can only determine the below, if all packages are in by-name, since
       // we can't reliably relate changed files to packages outside by-name.
-      checklist[`${user.login} is a maintainer of all touched packages.`] =
-        eligible.has(user.id)
+      checklist[
+        `${user.login} is a maintainer of all touched packages on the ${pull_request.base.ref} branch.`
+      ] = eligible.has(user.id)
     }
   } else {
     // This is only used when no user is passed, i.e. for labeling.
