From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: fix cross compilation
Date: Wed, 04 Nov 2026 08:36:45 +0000
Message-ID: <577514.rc4465387906@nixpkgs.nixlore.dev>
In-Reply-To: <577514.patch.86fe0a62745d@nixpkgs.nixlore.dev>
References: <577514@nixpkgs.nixlore.dev> <577514.patch.86fe0a62745d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577514#discussion_r4465387906
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
> @@ -46,6 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch =
> +    # tests/modules/Makefile hardcodes CC=gcc and LD=gcc on Linux, which breaks cross-compilation
> +    # Use ?= so the environment CC is respected
> +    # see https://github.com/redis/redis/issues/15395
> +    ''
> +      substituteInPlace tests/modules/Makefile \
> +        --replace-fail 'CC = gcc' 'CC ?= gcc' \
> +        --replace-fail 'LD = gcc' 'LD ?= gcc'

```suggestion
        --replace-fail 'LD = gcc' 'LD = $(CC)'
```
