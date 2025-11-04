From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: improve parallelism
Date: Tue, 04 Nov 2025 16:34:46 +0000
Message-ID: <458409.rc2491229498@nixpkgs.nixlore.dev>
In-Reply-To: <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
References: <458409@nixpkgs.nixlore.dev> <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458409#discussion_r2491229498
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -7,7 +7,9 @@ name: Bot
>  
>  on:
>    schedule:
> -    - cron: '05,15,25,35,45,55 * * * *'
> +    # Run every 5m
> +    # i.e., at each of the listed minutes, every hour
> +    - cron: '02,07,12,17,22,27,32,37,42,47,52,57 * * * *'

This didn't work out too well, yet: https://github.com/NixOS/nixpkgs/actions/workflows/bot.yml

Github is just not scheduling closer than 10 minute intervals. Will observe for a few hours, but we might need to go back to 10 minutes.
