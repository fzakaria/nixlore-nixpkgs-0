From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Thu, 25 Jun 2026 14:57:16 +0000
Message-ID: <513224.rc3475382718@nixpkgs.nixlore.dev>
In-Reply-To: <513224.rc3462842071@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.rc3462842071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3475382718
X-GitHub-Login: qweered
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

 1. Reworded to explicitly ask for a fresh @NixOS/nixpkgs-merge-bot merge after a push.
 2. I dug into this: expectedHeadOid only pins the SHA at enable time, so on its own it wouldn't stop auto-merge firing on a later commit. But GitHub disables auto-merge whenever a user without write access pushes to the head branch ([docs](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request#about-auto-merge)). Merge-bot users are non-committers by definition, so the bypass you describe disarms auto-merge automatically — and a committer's push isn't an escalation since they can merge directly.
