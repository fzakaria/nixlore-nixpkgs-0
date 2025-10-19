From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sun, 19 Oct 2025 17:44:53 +0000
Message-ID: <452963.c3419836025@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3419836025
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rafaelrc7, while I was at it, I decided to change the patch a bit: https://github.com/AlexandreRouma/SDRPlusPlus/compare/master...zaninime:SDRPlusPlus:adapt-nix?expand=1
> 
> The differences are:
> 
>     1. `@prefix@` is replaced only when present, so the configurability of the paths is not lost.
> 
>     2. `@prefix@` is also put back in the configuration saved on the disk. This was not necessary before, as the path was unconditionally replaced during config load, however I found it confusing to see an invalid path written in the config file.
> 
>     3. The prefix can be overridden by setting the env var `SDRPP_PREFIX`. This helps with building a custom sdrpp derivation with extra modules.
> 
> 
> Do you think it's worth adding to this PR?

The code seems fine, and I guess does help experimenting with other modules, so I think it is worth it.
