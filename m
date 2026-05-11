From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 11 May 2026 19:09:06 +0000
Message-ID: <514080.rc3221471504@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214389511@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214389511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3221471504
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

`getDeprecatedPhase` is now a local inside the `writeTextFile` builder.

I still exposed `passthru.__getDeprecatedCheckPhase-andles` for test cases and `passthru.__getDeprecatedCheckPhase-constructorName` for derived build helper to customise error messages.

Instead of exposing `getDeprecatedPhases`, I expose `passthru.__getDeprecatedCheckPhase`, which returns `finalAttrs.checkPhase` with warning/error messages.
Derived build helpers (such as `writeShellApplication`) are going to need this when transitioning to `installCheckPhase`.
