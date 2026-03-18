From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tcl.tclRequiresCheckHook: init
Date: Wed, 18 Mar 2026 15:07:03 +0000
Message-ID: <500462.rc2954124549@nixpkgs.nixlore.dev>
In-Reply-To: <500462.patch.910bdbb03360@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev> <500462.patch.910bdbb03360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462#discussion_r2954124549
X-GitHub-Login: SuperSandro2000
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

Should we use canExecute here or does that not work?
