From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: migrate to meta.problems
Date: Tue, 21 Jul 2026 12:42:39 +0000
Message-ID: <533181.rc3622198543@nixpkgs.nixlore.dev>
In-Reply-To: <533181.patch.95b27df2a5cb@nixpkgs.nixlore.dev>
References: <533181@nixpkgs.nixlore.dev> <533181.patch.95b27df2a5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533181#discussion_r3622198543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
> @@ -133,6 +133,15 @@ rec {
>        nixpkgsInternalUseAllowed = false;
>        automatic = null;
>      };
> +    # A package that is legitimately not applicable to the current configuration (as opposed to
> +    # `broken`, which signals a Nixpkgs-side bug). Defaults to an error that is bypassed by

`broken = true` can also mean that the package is broken because of upstream. I would either completely remove `, which signals a Nixpkgs-side bug` or replace it with `, which signals the package is plainly failing to build currently` or something like this.
