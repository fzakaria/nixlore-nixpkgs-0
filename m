From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Sun, 21 Sep 2025 18:37:22 +0000
Message-ID: <444257.rc2366342355@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2365699970@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2365699970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2366342355
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -42,6 +47,13 @@ let
> [...]
>        mkCoqDerivation = lib.makeOverridable (callPackage ../build-support/coq { });
>  
> +      coq = coq.overrideAttrs (oldAttrs: {
> +        passthru = (oldAttrs.passthru or { }) // {
> +          pkgs = coqPackages;
> +          inherit withPackages withPackages';
> +        };
> +      });

Hmm, good point. I looked into it and found the following:

1. I had stuck `pkgs` on here so you can access `coq.pkgs`, which seemed like a good thing to do (analogous to `python3.pkgs`). That part wouldn't be able to go in the coq `default.nix`.
2. The coq `default.nix` unfortunately defines its derivation as `self` and then does a couple final transformations on it at the end, making it hard to access the final Coq derivation to pass into `with-packages.nix` without further restructuring. I tried to do this and then realized--
3. We also have to pass `stdlib` into `with-packages.nix` to ensure it's included, and it's only available in `coq-packages.nix`.

So I think it's best to keep it as-is.
