From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 24 Sep 2025 01:18:09 +0000
Message-ID: <444257.rc2373813181@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2365699970@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2365699970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2373813181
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

Okay, I removed the `pkgs` part.

This diff looks nice but it has a basic problem: the `rocqPackages` that you're passing into the callback isn't the desired package set in general. This comes from `rocq-packages.nix`, which is a whole separate file. I don't know why the package set is passed into the `coq` derivation for versions >= 9.0 (i.e. Rocq) but not for the lower versions. It seems like the major version bump / name change has introduced some messiness here.

AFAICT the way this normally works is that the `coq` derivation is prior to the `coqPackages` derivation. I guess I could try restructuring this so the `coqPackages` are passed into the `coq` derivation, but I'm not sure I should do that without a better understanding of what's going on here re: the 9.0 migration.

Btw I guess at some point we'll want to add `rocq-core.withPackages` as well. But it seems at the moment that hardly any packages are in `rocqPackages`.

For now, I've responded to @proux01 's feedback and things seem to work. What do you think?
