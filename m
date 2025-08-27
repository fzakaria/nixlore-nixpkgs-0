From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix powerpc-linux cross compilers; lib.systems: add ppc32 target
Date: Wed, 27 Aug 2025 17:19:59 +0000
Message-ID: <437113.rc2304763003@nixpkgs.nixlore.dev>
In-Reply-To: <437113.patch.cef41a5fd1ed@nixpkgs.nixlore.dev>
References: <437113@nixpkgs.nixlore.dev> <437113.patch.cef41a5fd1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437113#discussion_r2304763003
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix b/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
> @@ -47,11 +47,14 @@ in
> [...]
> +    stdenv.targetPlatform.isLoongArch64 || stdenv.targetPlatform.isS390 || stdenv.targetPlatform.isAlpha
> +  )
> +  ''
> +    touch libgcc/config/${stdenv.targetPlatform.parsed.cpu.family}/crt{i,n}.S
> +  ''
> +)
> ++ lib.optionalString (stdenv.targetPlatform.isPower && !stdenv.targetPlatform.isPower64) ''
> +  touch libgcc/config/rs6000/crt{i,n}.S

Just checking: rs6000 isn't a CPU family like the above case, is it?
