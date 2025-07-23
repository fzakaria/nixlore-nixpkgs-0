From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 19:28:09 +0000
Message-ID: <426629.rc2226457589@nixpkgs.nixlore.dev>
In-Reply-To: <426629.rc2224612254@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev> <426629.rc2224612254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#discussion_r2226457589
X-GitHub-Login: emilazy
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

> Or, to put it differently: With this PR, we _don't expect eval failures anymore_. Every eval failure that you get when evaling the entirety of nixpkgs is considered a problem, supposed to be fixed. * That was not the case before, where some eval failures were expected and OK.

Doesn’t a licence or platform check failing count as an eval failure, though? And isn’t recursing into non‐recursed‐on‐Hydra package sets still going to turn up failures this doesn’t check?

> But I'm also not clear how we'd report rebuilds then, we couldn't really track which packages are rebuilds for hydra and which are not. Or could we?

I’d probably just ignore them for rebuilds, as now. The rebuild label is mostly useful for Hydra decisions. (Which is why it’s a pain that it doesn’t include NixOS tests, but that’s hard to fix.)
