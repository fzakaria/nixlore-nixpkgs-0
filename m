From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 14:11:33 +0000
Message-ID: <451168.rc2424156651@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424156651
X-GitHub-Login: emilazy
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

I would like to keep the current syntax for using the bot, because people are used to it and if we want to improve the ergonomics then a non‐comment‐based flow seems better than bikeshedding over the comment format. (We would want to keep backwards compatibility for a while even if we did change the invocation.)

For actual merges, I am fine with it all being grouped under nixpkgs-ci. It does mean that if we have CI do other kinds of merges than merge bot ones, we won’t easily be able to distinguish those for statistics. Being able to decommission an app with high permissions seems nice. OTOH, using the existing bot would be in the spirit of a 1:1 port.
