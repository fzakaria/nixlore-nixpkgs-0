From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 21:36:14 +0000
Message-ID: <513858.rc3213923793@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213732285@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213732285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213923793
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -429,17 +432,24 @@ let
> [...]
> +              index + 1
> +            else if isList dep then
> +              seq (checkDependencyList' ([ index ] ++ positions) name dep) (index + 1)
> +            else
> +              throw "Dependency is not of a valid type: ${
> +                concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
> +              }${name} for ${attrs.name or attrs.pname}"
> +          ) 1 deps) deps;

I'd certainly like to deprecate this when we can. I don't see a reason nixpkgs consumers can't just `++` lists together.
