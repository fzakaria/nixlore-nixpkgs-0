From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 05:50:38 +0000
Message-ID: <514080.rc3214389511@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3214389511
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

I wrote what I think about this function downwards. Unless you wish to expose this function in a more exposed location, I think you should make it even more private and easier to maintain and read.
