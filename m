From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.devShellTools.nixos: deprecate phases
Date: Wed, 27 Aug 2025 09:54:24 +0000
Message-ID: <435081.rc2303453554@nixpkgs.nixlore.dev>
In-Reply-To: <435081.patch.ec5b4c727547@nixpkgs.nixlore.dev>
References: <435081@nixpkgs.nixlore.dev> <435081.patch.ec5b4c727547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435081#discussion_r2303453554
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -54,9 +54,7 @@ stdenv.mkDerivation (
>        lib.catAttrs "shellHook" (lib.reverseList inputsFrom ++ [ attrs ])
>      );
>  
> -    phases = [ "buildPhase" ];
> -
> -    buildPhase = ''
> +    buildCommand = ''

The existence of a `buildCommand` turns off phase execution in `genericBuild` altogether.

https://github.com/NixOS/nixpkgs/blob/b47e6c97edba72ee20b27a26bbcea363409f9c5d/pkgs/stdenv/generic/setup.sh#L1779-L1786

The underlying goal of https://github.com/NixOS/nixpkgs/issues/28910 is to make the execution of phases more regular by default.

Considering that this is not just a derivation, but a helper function that produces derivations (or shells with stdenv builder functionality), I don't know if that's what we're achieving with this.

Specifically, if someone has a `mkShell` shell where they've restored the phases (in `// rest` below), they will find that `genericBuild` in their shell has stopped working.
