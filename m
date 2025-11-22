From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:10:14 +0000
Message-ID: <464046.c3567013495@nixpkgs.nixlore.dev>
In-Reply-To: <464046@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#issuecomment-3567013495
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther looks like you added this to the merge queue before I pushed the below. Should I make another PR, or am I mistaken that this could be needed?

```diff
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
```
