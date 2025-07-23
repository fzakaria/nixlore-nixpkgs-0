From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 14:34:11 +0000
Message-ID: <426629.rc2225807258@nixpkgs.nixlore.dev>
In-Reply-To: <426629.rc2224612254@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev> <426629.rc2224612254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#discussion_r2225807258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -113,14 +113,6 @@ with pkgs;
> [...]
> -  ### Evaluating the entire Nixpkgs naively will fail, make failure fast
> -  AAAAAASomeThingsFailToEvaluate = throw ''
> -    Please be informed that this pseudo-package is not the only part
> -    of Nixpkgs that fails to evaluate. You should not evaluate
> -    entire Nixpkgs without some special measures to handle failing
> -    packages, like using pkgs/top-level/release-attrpaths-superset.nix.
> -  '';
> -

> (It would be cool to catch evaluation errors in non‐recursed package sets too but I don’t know how much of a pain that would be.)

It would increase eval time, ofc. But I'm also not clear how we'd report rebuilds then, we couldn't really track which packages are rebuilds for hydra and which are not. Or could we?
