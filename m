From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 15:37:56 +0000
Message-ID: <498543.c4032395847@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4032395847
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rationale behind adding `services.radicle.radSystemPackage` is twofold:
> 
>     1. it provides a natural place to document the existence of `rad-system`
> 
>     2. it makes it easily available if people want to use it in scripts (eg. right now I'm using `lib.findFirst (p: p.name == "rad-system") (throw "rad-system not found") config.environment.systemPackages` to get a hold on it).
> 
> 
> As for the name, I thought "package" would be more easily understood than "derivation": expect us nixos nerds, I guess users don't even know what the difference is (I'd bet most of them don't even know the meaning of derivation).


Providing your `PATH` contains `/run/current-system/sw/bin`, your script can test for its presence with `command -v rad-system`, and directly call it with `rad-system` as it would call `rad`.
I do not understand your script's need to fetch it from `config`.
I would just mention `rad-system` in the description of `services.radicle.enable`,
`rad-system` is a workaround that we should be able to remove with `systemd` v258's `systemd-analyze unit-shell`.
