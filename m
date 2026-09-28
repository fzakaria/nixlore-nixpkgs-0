From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: convert more to TypeScript
Date: Mon, 28 Sep 2026 08:47:39 +0000
Message-ID: <567584.rc4120191284@nixpkgs.nixlore.dev>
In-Reply-To: <567584.rc4120132851@nixpkgs.nixlore.dev>
References: <567584@nixpkgs.nixlore.dev> <567584.rc4120132851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567584#discussion_r4120191284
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

E.g. in `lint-commits.ts` you had:
```typescript
type GitHub = InstanceType<typeof import('@actions/github/lib/utils').GitHub>
type Context = typeof import('@actions/github').context
type Core = typeof import('@actions/core')

interface LintCommitsProps {
  github: GitHub
  context: Context
  core: Core
  repoPath?: string
}

export default async function lintCommits({
  github,
  context,
  core,
  repoPath,
}: LintCommitsProps) {
```
, similar in `reviews.ts`, ...

`SupportedSystemsProps` in `supportedSystems.ts` has inline imports, but I suppose in that instance the file is so tiny it doesn't matter.
