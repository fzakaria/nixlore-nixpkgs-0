From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sagelib: remove unused deps
Date: Tue, 28 Oct 2025 10:52:13 +0000
Message-ID: <456366.rc2469035839@nixpkgs.nixlore.dev>
In-Reply-To: <456366.patch.25d75455b87b@nixpkgs.nixlore.dev>
References: <456366@nixpkgs.nixlore.dev> <456366.patch.25d75455b87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456366#discussion_r2469035839
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
> @@ -138,7 +133,6 @@ buildPythonPackage rec {
>      fflas-ffpack
>      flint
>      gap
> -    giac

`giac` is still present in `sage-env.nix` and `sage-with-env.nix`, and therefore it still gets used in doctests such as `src/sage/interfaces/giac.py` via the `pexpect` interface. Since it still gets used in doctests, I'd prefer we keep `giac`. Although it is optional, it is a very useful integration backend when available, and we don't have a good system for optional Sage packages in Nixpkgs.

It's true that some of the `giac` functionality in Sage (namely, the part which uses `libgiac` via Cython) was moved to a separate `sagemath-giac` Python package. But the `giac` binary is also used, and hopefully I will package `sagemath-giac` soon (I was unaware of it until now). Keeping it seems like the best plan for now.

Other than that, I'm happy with the PR. Thanks!
