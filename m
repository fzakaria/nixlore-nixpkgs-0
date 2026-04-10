From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: fix WHEEL file reproducibility by hardcoding version
Date: Fri, 10 Apr 2026 07:20:12 +0000
Message-ID: <463384.c4221896175@nixpkgs.nixlore.dev>
In-Reply-To: <463384@nixpkgs.nixlore.dev>
References: <463384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463384#issuecomment-4221896175
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `setuptools/version.py` queries installed package metadata at runtime via `metadata.version('setuptools')`. When setuptools builds its own wheel, this version gets embedded in the `Generator:` field of the WHEEL file.

Sure, that makes sense - I'm just surprised the "installed package metadata" in the build sandbox is not deterministic.

> Depending on build environment state

So the environment state changes during the build and it's nondeterministic if it's queried before or after that change?

> You can reproduce it like this:
>
>     nix-build -A python3Packages.setuptools && nix-build -A python3Packages.setuptools --check --keep-failed

That shows me my local builds produced 1.0 and hydra produced 80.10.1 - but doesn't give me a way to recreate the situation that led to the 80.10.1 on hydra.

Anyway, while I'd prefer to understand this better, and it would be cool if an upstreamable solution were possible, I'm OK with giving up on that for now and just having the package reproducible in nixpkgs ;)
