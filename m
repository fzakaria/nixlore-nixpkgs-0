From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 14:10:42 +0000
Message-ID: <426629.rc2225741291@nixpkgs.nixlore.dev>
In-Reply-To: <426629.rc2224612254@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev> <426629.rc2224612254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#discussion_r2225741291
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

No, let’s keep it. It’s easy to try and evaluate an entire Nixpkgs and the result is bad even if you just run into a licence or platform check. Plus, the eval jobset will never catch things in non‐recursed attribute sets, I believe.
