From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBI: fix gnu -> musl cross
Date: Thu, 16 Oct 2025 16:54:31 +0000
Message-ID: <452642.rc2436725816@nixpkgs.nixlore.dev>
In-Reply-To: <452642.patch.2e30a0f7fcd1@nixpkgs.nixlore.dev>
References: <452642@nixpkgs.nixlore.dev> <452642.patch.2e30a0f7fcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452642#discussion_r2436725816
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9990,8 +9990,10 @@ with self;
> [...]
>      };
>  
> -    env = lib.optionalAttrs stdenv.cc.isGNU {
> -      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
> +    env = {
> +      NIX_CFLAGS_COMPILE =
> +        lib.optionalString stdenv.cc.isGNU "-Wno-error=incompatible-pointer-types"
> +        + lib.optionalString stdenv.hostPlatform.isMusl " -Doff64_t=off_t";

Upstream? Generally there's no good reason to be using `off64_t` any more.
