From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tcl.tclRequiresCheckHook: init
Date: Wed, 18 Mar 2026 16:56:27 +0000
Message-ID: <500462.rc2954888985@nixpkgs.nixlore.dev>
In-Reply-To: <500462.rc2954124549@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev> <500462.rc2954124549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462#discussion_r2954888985
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
> @@ -51,10 +51,15 @@ let
> [...]
> -        ];
> +        nativeBuildInputs =
> +          nativeBuildInputs
> +          ++ [
> +            makeWrapper
> +            tcl
> +          ]
> +          ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [

Yes we can. Apparently I copied an outdated pattern from the python equivalent. Fixed.
