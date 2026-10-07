From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, steelix: fix Haskell grammar heap corruption with GCC 16
Date: Wed, 07 Oct 2026 16:05:32 +0000
Message-ID: <569589.rc4209130654@nixpkgs.nixlore.dev>
In-Reply-To: <569589.rc4205241292@nixpkgs.nixlore.dev>
References: <569589@nixpkgs.nixlore.dev> <569589.rc4205241292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569589#discussion_r4209130654
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -66,22 +66,36 @@ let
> [...]
> +      # Avoid a collision with glibc 2.44's bsearch macro.
> +      # Remove once the pinned Perl grammar includes:
> +      # https://github.com/tree-sitter-perl/tree-sitter-perl/pull/220
> +      postPatch = ''
> +        rm src/bsearch.c
> +        substituteInPlace src/tsp_unicode.h \
> +          --replace-fail '#include "bsearch.c"' ""
> +      '';

If a compile flag works I would prefer it because is less fragile than patching. But it's out of scope in this PR and I've not time right now, it can be addressed later.
This override was already there, this PR is only moving it in a named overlay.
