From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Thu, 03 Dec 2026 21:19:41 +0000
Message-ID: <515233.rc4791654047@nixpkgs.nixlore.dev>
In-Reply-To: <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev> <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#discussion_r4791654047
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -286,6 +287,11 @@ let
>      ++ lib.optionals enableDefaultPie [
>        "--enable-default-pie"
>      ]
> +    ++ lib.optionals enableDefaultStaticPie [
> +      # Conceptually similar to setting --enable-default-pie.
> +      # static -> static-pie, skipped if -r or -shared or -no-pie are set.
> +      "--with-specs=%{!r:%{!shared:%{!no-pie:%{static:%<static -static-pie}}}}"
> +    ]

A bit of a silly question, but how would this help with compiling e.g. static libstdc++ or other libraries as position independent? Would that need some changes to `makeStaticLibraries` adapter?
