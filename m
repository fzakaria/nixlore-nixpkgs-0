From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Thu, 30 Oct 2025 13:34:06 +0000
Message-ID: <451168.rc2478128737@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2478128737
X-GitHub-Login: wolfgangwalther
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

> Re b): my preference would be to continue using the merge-bot app to merge PRs. I understand why this causes issues with (things like) ratelimits, though.
> 
> Don't we already deal with having multiple tokens (ci, owner, gh-actions) in some other workflows, though?
> 
> If we're only using the merge-bot for the actual enqueue mutation, then I doubt we'll need to worry too much about its effect on ratelimits for now.

I agree that ratelimits are unlikely to be a concern for the merge-bot part.

Handling a second token would introduce complexity that I would like to avoid. The labeler/bot/lifecycle/whatever workflow would have to deal with two tokens at the same time - which is something that is not natively supported by `actions/github-script`. We'd have to roll our own. I'm not a fan of rolling my own token handling when it's not needed - especially for a token with these permissions.

By now, I think it's entirely fine to have these merges appear as done by `nixpkgs-ci[bot]`. The automated github team syncs appear the same way, see https://github.com/NixOS/nixpkgs/pull/456477/commits/1bf1e79f7dca5d9877f28aaa282ae9d3e0915910.
