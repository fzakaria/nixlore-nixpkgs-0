From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Sun, 03 May 2026 10:51:48 +0000
Message-ID: <515233.rc3177995616@nixpkgs.nixlore.dev>
In-Reply-To: <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev> <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#discussion_r3177995616
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -286,6 +287,11 @@ let
>      ++ lib.optionals enableDefaultPie [
>        "--enable-default-pie"
>      ]
> +    ++ lib.optionals enableDefaultStaticPie [
> +      # Conceptually similar to setting --enable-default-pie; converts -static to -static-pie.
> +      # Skips when the link is -shared or -r which conflict with -static-pie
> +      "--with-specs=%{shared|r:%<static} %{!shared:%{!r:%{static:%<static -static-pie}}}"

Why do we need to remove -static if -shared or -r is given?  Shouldn't we make no change in that case?
