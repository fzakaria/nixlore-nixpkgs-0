From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: reduce allocations in evalModules and mergeModules
Date: Wed, 15 Apr 2026 15:48:10 +0000
Message-ID: <510048.rc3087698859@nixpkgs.nixlore.dev>
In-Reply-To: <510048.patch.b787ee3d40fb@nixpkgs.nixlore.dev>
References: <510048@nixpkgs.nixlore.dev> <510048.patch.b787ee3d40fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510048#discussion_r3087698859
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -117,18 +117,23 @@ let
> [...]
> +          }
> +          ++ optional hasLegacyCheck {
> +            config = {
> +              _module.check = mkDefault check;
> +            };
> +          }
> +        else
> +          modules;

> * When `evalModules` is called without deprecated `args`/`check` parameters (the common case), avoid `modules ++ []` which copies the entire module list for no reason.

That's not what happens. Nix returns the non-empty list without copying in this scenario, so the overhead is negligible. [code](https://github.com/NixOS/nix/blob/8bdee4d8dbc1100c0a467312256e1bcca41ffe72/src/libexpr/eval.cc#L2054-L2056)
The new code adds an extra binding that will stick around in memory until the whole config can be GCed.
