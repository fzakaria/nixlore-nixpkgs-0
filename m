From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 14:17:38 +0000
Message-ID: <451168.rc2424174345@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424174345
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

> OTOH, using the existing bot would be in the spirit of a 1:1 port.

It comes with all kinds of additional complexities, though: Different tokens, means different API rate limits. These need to be bottleneck-ed correctly. The tokens need to be managed. I don't think this complexity is worth it.

> It does mean that if we have CI do other kinds of merges than merge bot ones, we won’t easily be able to distinguish those for statistics.

CI already does the periodic merges with this app. It also creates all the backport commits that way (although these won't be `--first-parent`, so can be filtered out for analysis).
