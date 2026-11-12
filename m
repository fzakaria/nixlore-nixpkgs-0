From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: switch from replace to replace-fail
Date: Thu, 12 Nov 2026 08:24:07 +0000
Message-ID: <585158.rc4548005197@nixpkgs.nixlore.dev>
In-Reply-To: <585158@nixpkgs.nixlore.dev>
References: <585158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585158#discussion_r4548005197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -337,7 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # This should kill all the stdinc frameworks that gcc and friends like to
>    # insert into default search paths.
>    + lib.optionalString hostPlatform.isDarwin ''
> -    substituteInPlace gcc/config/darwin-c.c \
> +    substituteInPlace gcc/config/darwin-c.cc \
>        --replace 'if (stdinc)' 'if (0)'

This should be `--replace-fail` probably, which would also help detecting such typos.
