From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Fri, 24 Oct 2025 00:29:27 +0000
Message-ID: <451168.rc2458134906@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2458134906
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -3,7 +3,7 @@
>  # access to the GitHub API. This means that it should not evaluate user input in
>  # a way that allows code injection.
>  
> -name: Labels
> +name: Bot

Kinda awkward, but this thread is now discussing a) the name for the workflow, b) the gh-app to use to merge PRs, and c) whether we can edit the merge-commit message.

Re a): I'm not really keen on any of the names suggested so far (bot, lifecycle, sync), but I think I like "bot" a tiny bit less than the others.

Re b): my preference would be to continue using the merge-bot app to merge PRs. I understand why this causes issues with (things like) ratelimits, though.

Don't we already deal with having multiple tokens (ci, owner, gh-actions) in some other workflows, though?

If we're only using the merge-bot for the actual enqueue mutation, then I doubt we'll need to worry too much about its effect on ratelimits for now.

Re c): see https://github.com/NixOS/nixpkgs-merge-bot/issues/100#issuecomment-3302532147
