From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Tue, 23 Jun 2026 20:48:16 +0000
Message-ID: <513224.rc3462842071@nixpkgs.nixlore.dev>
In-Reply-To: <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3462842071
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -219,12 +273,17 @@ async function handleMerge({
> [...]
> +      return {
> +        reaction: 'ROCKET',
> +        messages: [
> +          `:heavy_check_mark: Enabled Auto Merge (#306934)`,
> +          '',
> +          '> [!TIP]',
> +          '> [Auto Merge](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request) will queue this PR once required CI checks succeed.',
> +          "> If CI fails instead, nothing will happen until it's fixed and passes.",

#### 1.
Is this glossing over the fact that pushing again should need another `@NixOS/nixpkgs-merge-bot merge` comment?

Should we repeat the "comment again" advice from the "doing nothing" comment?

#### 2.
Come to think of it, do we actually disable "auto merge" when another push happens? If not, that's a potential method for bypassing the "merge bot can only be used against the latest push" policy.

Beyond the scope of this PR, but potentially concerning...
