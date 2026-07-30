From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recurseIntoAttrsWith: init
Date: Thu, 30 Jul 2026 00:12:53 +0000
Message-ID: <482817.rc3678918328@nixpkgs.nixlore.dev>
In-Reply-To: <482817.rc2753956392@nixpkgs.nixlore.dev>
References: <482817@nixpkgs.nixlore.dev> <482817.rc2753956392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r3678918328
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -386,6 +369,21 @@ let
> [...]
> +      type = types.uniq (
> +        types.enum [
> +          "hydra"
> +          "eval"
> +          "search"
> +        ]
> +      );
> +      default = "eval";

> because eval recursionMode will be unused initially.

This means `emacsPackages` will still not be evaluated by CI even if it is called with `eval = true`, right?

Recently, I find that CI won't request maintainers of `emacsPackages.foo` for review. #547165 is an example: `emacsPackages.ghostel.meta.maintainers` are not requested by CI.  I guess it is caused by `emacsPackages` not being evaluated in CI.  It would be good to eval `emacsPackages` in CI to fix this.

---

Thanks for this PR!
