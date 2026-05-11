From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 11 May 2026 06:59:00 +0000
Message-ID: <514080.rc3216868226@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214389511@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214389511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3216868226
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -122,24 +122,7 @@ rec {
> [...]
> -          in
> -          lib.optionalString (finalAttrs ? ${n} && finalAttrs.${n} != "" && finalAttrs.${n} != null) (
> -            handle ''
> -              writeTextFile: ${name}: Deprecated ${n} found at ${pos.file}:${toString pos.line}
> -                Use ${alt} instead.
> -            '' finalAttrs.${n}
> -          );
> +        getDeprecatedPhase = finalAttrs.passthru.__writeTextFile-getDeprecatedPhase;

> Could you elaborate how to make it "more exposed" or "even more private"?

"even more private" is equivalent to "_less_ exposed". What I'm saying is, that if this function is worth exposing, it should be defined outside of the passthru of a specific builder that happens to be using it -- maybe even in `lib.`. And, if it is not that useful that it shouldn't be so exposed, let's bring it down to the narrowed form in which it was before the generalization commit, so it will be easier to read and maintain.
