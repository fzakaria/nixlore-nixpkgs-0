From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 14:25:52 +0000
Message-ID: <553786.rc3813862703@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3813712836@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3813712836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3813862703
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/package.json b/ci/github-script/package.json
> @@ -4,6 +4,10 @@
>      "Keep `@actions/core` and `@actions/github` in sync with",
>      "https://github.com/actions/github-script/blob/main/package.json."
>    ],
> +  "scripts": {
> +    "check": "tsc -p tsconfig.json",
> +    "test": "node --test"
> +  },

I'd suggest something like this:

Patch 1 is a standalone commit introducing npm scripts. Patch 2 then squashes into your existing `ci/github-script/check-target-branch: add policy tests`, replacing the scripts block you added. Patch 2 also avoids the need for `.github: run ci/github-script tests`.
```patch
From afdd803412ce71f505060db80ad11f2649623d6f Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Wed, 19 Aug 2026 15:21:26 +0100
Subject: [PATCH 1/2] ci/github-script: add npm scripts

Allows running `npm run typecheck` or `npm test`.
---
 .github/workflows/check.yml   | 4 ++--
 ci/github-script/package.json | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 8a8412701554..7ee2d0c158b7 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -159,8 +159,8 @@ jobs:
         run: ln -s "$PWD/trusted/ci/github-script/node_modules" untrusted/ci/github-script/node_modules
         working-directory: nixpkgs
 
-      - name: Type-check ci/github-script
-        run: tsc --build
+      - name: Check ci/github-script
+        run: npm test
         working-directory: nixpkgs/untrusted/ci/github-script
 
   owners:
diff --git a/ci/github-script/package.json b/ci/github-script/package.json
index bba0431f80e2..e495941ca4cc 100644
--- a/ci/github-script/package.json
+++ b/ci/github-script/package.json
@@ -1,5 +1,9 @@
 {
   "private": true,
+  "scripts": {
+    "typecheck": "tsc --build",
+    "test": "npm run typecheck"
+  },
   "//": [
     "Keep `@actions/core` and `@actions/github` in sync with",
     "https://github.com/actions/github-script/blob/main/package.json."
-- 
2.55.0
```
```patch
From d95635e50ed0a13423bcf08de3d430143d284305 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Wed, 19 Aug 2026 15:22:36 +0100
Subject: [PATCH 2/2] fixup! ci/github-script/check-target-branch: add policy
 tests

---
 ci/github-script/package.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/package.json b/ci/github-script/package.json
index e495941ca4cc..84555f8dc372 100644
--- a/ci/github-script/package.json
+++ b/ci/github-script/package.json
@@ -2,7 +2,8 @@
   "private": true,
   "scripts": {
     "typecheck": "tsc --build",
-    "test": "npm run typecheck"
+    "testsuite": "node --test",
+    "test": "npm run typecheck && npm run testsuite"
   },
   "//": [
     "Keep `@actions/core` and `@actions/github` in sync with",
-- 
2.55.0
```
