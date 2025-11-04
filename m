From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: improve parallelism
Date: Tue, 04 Nov 2025 12:14:26 +0000
Message-ID: <458409.rc2490276958@nixpkgs.nixlore.dev>
In-Reply-To: <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
References: <458409@nixpkgs.nixlore.dev> <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458409#discussion_r2490276958
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -7,7 +7,7 @@ name: Bot
>  
>  on:
>    schedule:
> -    - cron: '05,15,25,35,45,55 * * * *'
> +    - cron: '02,07,12,17,22,27,32,37,42,47,52,57 * * * *'

We didn't have this before, but is it worth adding a brief explaination? Cron can be intimidating on a first read.

```suggestion
    # Run every 5m
    # i.e., at each of the listed minutes, every hour
    - cron: '02,07,12,17,22,27,32,37,42,47,52,57 * * * *'
```
