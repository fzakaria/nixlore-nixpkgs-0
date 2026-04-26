From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 21:02:29 +0000
Message-ID: <513729.rc3144161558@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144067737@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144067737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144161558
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -589,19 +596,19 @@ let
> [...]
> -          buildInputs = elemAt (elemAt dependencies 1) 1;
> -          depsTargetTarget = head (elemAt dependencies 2);
> +          depsBuildBuild = head buildDependencies;
> +          nativeBuildInputs = elemAt buildDependencies 1;
> +          depsBuildTarget = elemAt buildDependencies 2;
> +          depsHostHost = head hostDependencies;
> +          buildInputs = elemAt hostDependencies 1;
> +          depsTargetTarget = head targetDependencies;

(Formatter is unhappy.)

I wonder if you would get benefit from inlining the `map`s into `checkDependencyList`, which already does its own deep maps and constructs lists only to have them consumed again. (Not that you are obligated to optimize this entire file here! But it seems like it could potentially be big, as long as `drv.__spliced.${foo}` isn’t meaningfully slower than doing it with a literal identifier.)

> Darwin users also get only a single `concatLists`.

As in, because `allPropagatedDependencies` is only used on Darwin? (`allDependencies` is used there too.)
