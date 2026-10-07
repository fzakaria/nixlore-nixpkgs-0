From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, steelix: fix Haskell grammar heap corruption with GCC 16
Date: Wed, 07 Oct 2026 09:26:34 +0000
Message-ID: <569589.rc4205241292@nixpkgs.nixlore.dev>
In-Reply-To: <569589.patch.5f8720ba2e73@nixpkgs.nixlore.dev>
References: <569589@nixpkgs.nixlore.dev> <569589.patch.5f8720ba2e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569589#discussion_r4205241292
X-GitHub-Login: HigherOrderLogic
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

I have seen people use compiler flag to compile under C++17. Does that have any pros/cons over this one?
