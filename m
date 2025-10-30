From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Thu, 30 Oct 2025 13:40:45 +0000
Message-ID: <451168.rc2478160182@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2478160182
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

> I don’t associate the nixpkgs-ci account adjusting labels with the word “bot” at all. I only thought of the merge bot when seeing this – and of course those are two separate names, actually. Labels being adjusted by a job called “Bot” isn’t intuitive to me.

Odd. This is a very intuitive association for me. ofborg was handling the labels earlier, ofborg is a bot. We have implemented our own bot, GHA based. GitHub shows these apps as `nixpkgs-ci[bot]` - it even renders that little `bot` tag.

https://github.com/user-attachments/assets/c5918711-0a2e-4529-9b97-ef23f81b46f2
https://github.com/user-attachments/assets/9d32f904-7f1e-42f5-b66a-7c675423ba7c

I think "bot" is actually the *correct* term from a GitHub perspective here.

Yes, we have *some* bot activity in other workflows, such as periodic merges, reviewer requests (as of now, I eventually want to move them to the "bot" workflow as well), backports, team sync. But realistically, after doing the merge-bot part, *most* of what the bot does is in that one workflow.

I'd be happy to rename the other workflows to add a `bot-` prefix, so that it's clear we have all the "automation" stuff named that way.
