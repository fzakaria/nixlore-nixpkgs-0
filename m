From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.optuna: 4.4.0 -> 4.5.0
Date: Thu, 28 Aug 2025 12:56:32 +0000
Message-ID: <437881.c3233396308@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881#issuecomment-3233396308
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is super weird. When building `python312Packages.beetcamp`, I get the following:
> 
> ```
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for beetcamp-0.22.0-py3-none-any.whl
>   - beets not installed
> ```
> 
> while `beets` is in `dependencies`. Even weirder, `python313Packages.beetcamp` works just fine...

Ok, `beets` is actually not under `pythonPackages` but a regular package which takes `python3Packages` as input. So it's only providing files for `python313`.
I fixed it by overriding `python3Packages` with `self` in `top-level/python-packages.nix`.
