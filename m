From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Fri, 19 Dec 2025 20:15:19 +0000
Message-ID: <462247.rc2636188566@nixpkgs.nixlore.dev>
In-Reply-To: <462247.rc2635787778@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev> <462247.rc2635787778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#discussion_r2636188566
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/ghc-9.4-PPC-Support-ELF-v2-on-powerpc64-big-endian.patch b/pkgs/development/compilers/ghc/ghc-9.4-PPC-Support-ELF-v2-on-powerpc64-big-endian.patch
> @@ -0,0 +1,222 @@
> [...]
> +@@ -68,8 +68,8 @@ StgReturn:
> +         b _restfpr_14
> +
> + 	.section	.note.GNU-stack,"",@progbits
> +-# else // linux_HOST_OS
> +-# error Only Linux support for power64 little endian right now.
> ++# else // Not ELF v2
> ++# error Only ELF v2 supported.

Ah, needs https://gitlab.haskell.org/ghc/ghc/-/commit/05e5785a3157c71e327a8e9bdc80fa7082918739 as well…
