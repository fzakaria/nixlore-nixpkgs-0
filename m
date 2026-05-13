From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: cannot use custom updater endpoints
Date: Wed, 13 May 2026 22:24:55 +0000
Message-ID: <519923.c4445666574@nixpkgs.nixlore.dev>
In-Reply-To: <519923@nixpkgs.nixlore.dev>
References: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923#issuecomment-4445666574
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after further discussions, it seems that discord on nix is still attempting to use the v1 updater API which is no longer available as per these links: 

https://discord.com/api/modules/stable/versions.json
https://inject.shelter.uwu.network/shelter/modules/stable/versions.json

is there some way to allow discord to use the v2 API?

I am running discord with the `disableUpdates` attr set to false, as I manually set `SKIP_HOST_UPDATE` to true. The logs above are taken in this state. If I also add `SKIP_MODULE_UPDATE` I'm able to get at least OpenASAR to work, but this of course disables the client from even using the shelter module endpoint in any way.

Any help here would be appreciated. My current workaround has been to enable both `SKIP_HOST_UPDATE` and `SKIP_MODULE_UPDATE`, [update openASAR](https://github.com/NixOS/nixpkgs/pull/519864), and override equicord to the [latest available tag](https://gitlab.com/fazzi/nixohess/-/blob/main/modules/programs/discord.nix#L138), instead of using the sheltupdate endpoints. This creates extra hassle for me though and it'd be nice if I could get this working.
