From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 8.12 -> 9.0
Date: Sat, 07 Feb 2026 22:59:14 +0000
Message-ID: <487577.rc2778201527@nixpkgs.nixlore.dev>
In-Reply-To: <487577.rc2777894504@nixpkgs.nixlore.dev>
References: <487577@nixpkgs.nixlore.dev> <487577.rc2777894504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487577#discussion_r2778201527
X-GitHub-Login: magnetophon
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

No, it does not lead to a build failure, but one of the Ardour devs told me it's to prioritize ardour's file I/O over other applications.
