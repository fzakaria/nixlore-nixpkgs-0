From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: convert more to TypeScript
Date: Mon, 28 Sep 2026 08:40:06 +0000
Message-ID: <567584.rc4120132851@nixpkgs.nixlore.dev>
In-Reply-To: <567584.patch.00954dbca63b@nixpkgs.nixlore.dev>
References: <567584@nixpkgs.nixlore.dev> <567584.patch.00954dbca63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567584#discussion_r4120132851
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.ts b/ci/github-script/get-teams.ts
> @@ -1,32 +1,62 @@
> [...]
> +  github,
> +  context,
> +  core,
> +  outFile,
> +}: {
> +  github: GitHub
> +  context: typeof import('@actions/github').context
> +  core: typeof import('@actions/core')

I suspect it'd be more maintainable to extract type-aliases here:
```diff
diff --git a/ci/github-script/get-teams.ts b/ci/github-script/get-teams.ts
index 41d55bb10c49..d48be22b58d7 100644
--- a/ci/github-script/get-teams.ts
+++ b/ci/github-script/get-teams.ts
@@ -14,6 +14,8 @@ type Team = Awaited<
 type User = Awaited<
   ReturnType<GitHub['rest']['teams']['listMembersInOrg']>
 >['data'][number]
+type ActionsContext = typeof import('@actions/github').context
+type ActionsCore = typeof import('@actions/core')
 
 interface Result {
   [slug: string]: {
@@ -32,8 +34,8 @@ export default async ({
   outFile,
 }: {
   github: GitHub
-  context: typeof import('@actions/github').context
-  core: typeof import('@actions/core')
+  context: ActionsContext
+  core: ActionsCore
   outFile: string
 }) => {
   const org = context.repo.owner
```
?
