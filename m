From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 11:41:49 +0000
Message-ID: <514080.rc3214787312@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214389511@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214389511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3214787312
X-GitHub-Login: ShamrockLee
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

`passthru.__writeTextFile-getDeprecatedPhase-*` interface is now used by the test cases.

Could you elaborate how to make it "more exposed" or "even more private"?
