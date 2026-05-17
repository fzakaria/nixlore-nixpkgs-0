From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 17 May 2026 12:49:35 +0000
Message-ID: <514080.rc3254654482@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3254654482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -206,7 +208,15 @@ rec {
> [...]
>            // derivationArgs.meta or { };
> -        passthru = passthru // derivationArgs.passthru or { };
> +        passthru = {
> +          # Configure the checkPhase copatibility layer.
> +          __getDeprecatedCheckPhase-constructorName = "writeTextFile";
> +          __getDeprecatedCheckPhase-handles = { };
> +          # Facilitate derived build helpers' access to the deprecated checkPhase
> +          __getDeprecatedCheckphase = getDeprecatedPhase "checkPhase" "installCheckPhase";

I'm sorry it just doesn't feel correct to expose these functions... It feels too complex.
