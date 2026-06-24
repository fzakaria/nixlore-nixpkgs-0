From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Wed, 24 Jun 2026 07:12:26 +0000
Message-ID: <523484.rc3465206989@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3456446353@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3456446353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3465206989
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -548,7 +473,36 @@ let
> [...]
> +
> +    buildInputs = [ python ];
> +
> +    env = {
> +      AWS_LC_FIPS_SYS_CC = lib.getExe clang;
> +      AWS_LC_FIPS_SYS_CXX = "${clang}/bin/clang++";
> +      CC = lib.getExe clang;
> +      CXX = "${clang}/bin/clang++";

The upstream fix for this is to only set `AWS_LC_FIPS_SYS_CC`, but overriding `stdenv` is also fine:

https://github.com/goauthentik/authentik/blob/version/2026.5.0/lifecycle/container/Dockerfile#L143-L144
