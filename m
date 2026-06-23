From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Tue, 23 Jun 2026 20:45:03 +0000
Message-ID: <513224.rc3462824485@nixpkgs.nixlore.dev>
In-Reply-To: <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3462824485
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -197,16 +230,37 @@ async function handleMerge({
> [...]
> +      return {
> +        reaction: 'THUMBS_DOWN',
> +        messages: [
> +          ':x: Pull Request could not be merged: CI has failed (#305350).',
> +          '',
> +          '> [!TIP]',
> +          '> Auto Merge was not enabled, because it would never trigger while CI is failing.',
> +          '> Once CI passes again, comment `@NixOS/nixpkgs-merge-bot merge` to merge.',

How about something like:

```suggestion
          '> PRs cannot be merged while CI is failing.',
          '> Once CI is passing, comment `@NixOS/nixpkgs-merge-bot merge` again.',
```
?
