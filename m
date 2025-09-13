From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zenergy: 0-unstable-2025-04-15 -> 0-unstable-2025-08-31
Date: Sat, 13 Sep 2025 22:32:13 +0000
Message-ID: <441281.c3288910407@nixpkgs.nixlore.dev>
In-Reply-To: <441281@nixpkgs.nixlore.dev>
References: <441281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441281#issuecomment-3288910407
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First time backporting a merge request and I'm unable to run `nixpkgs-review`, it's failing evaluation in a package that is not depending or dependent on, quite unsure how to move forward from here.
>
> Error
> ```
> error:
>        … while querying the derivation named 'opencv-0.0.2.1'
> 
>        … while calling the 'getAttr' builtin
>          at <nix/derivation-internal.nix>:50:17:
>            49|     value = commonAttrs // {
>            50|       outPath = builtins.getAttr outputName strict;
>              |                 ^
>            51|       drvPath = strict.drvPath;
> 
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        … while evaluating derivation 'opencv-0.0.2.1'
> ```
Odd, works fine for me now. Maybe try again? It's possible there was an unrelated problem in release-25.05 that has since been fixed.

Also make sure you exclude linux_libre, as it does not build currently (#429993).
