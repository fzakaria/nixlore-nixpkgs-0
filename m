From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 8.12 -> 9.0
Date: Sat, 07 Feb 2026 22:03:00 +0000
Message-ID: <487577.rc2778136249@nixpkgs.nixlore.dev>
In-Reply-To: <487577.rc2777894504@nixpkgs.nixlore.dev>
References: <487577@nixpkgs.nixlore.dev> <487577.rc2777894504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487577#discussion_r2778136249
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
> @@ -190,6 +192,15 @@ stdenv.mkDerivation (
>      ]
>      ++ lib.optional optimize "--optimize";
>  
> +    env.NIX_CFLAGS_COMPILE = toString [
> +      # 'ioprio_set' syscall support:
> +      "-D_GNU_SOURCE"

Does that actually lead to a build failure though? `_GNU_SOURCE` is a flag that enables GNU C extensions whose absence should be handled gracefully by the build system.
