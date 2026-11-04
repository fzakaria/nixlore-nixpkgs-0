From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: fix cross compilation
Date: Wed, 04 Nov 2026 09:28:27 +0000
Message-ID: <577514.rc4465895599@nixpkgs.nixlore.dev>
In-Reply-To: <577514.rc4465387906@nixpkgs.nixlore.dev>
References: <577514@nixpkgs.nixlore.dev> <577514.rc4465387906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577514#discussion_r4465895599
X-GitHub-Login: flashonfire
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

in nixpkgs, where both CC and LD are set, both the pr you linked and my changes work in the same way.

I think patching the two lines is cleaner for nixpkgs rather than bringing a bigger patch from an inactive pr, but i can change it if you think it's better :slightly_smiling_face:
