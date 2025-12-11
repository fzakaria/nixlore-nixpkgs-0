From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: simplify overrideStdenvCompat and add nested-override support
Date: Thu, 11 Dec 2025 15:06:19 +0000
Message-ID: <455764.rc2610952702@nixpkgs.nixlore.dev>
In-Reply-To: <455764.rc2609065162@nixpkgs.nixlore.dev>
References: <455764@nixpkgs.nixlore.dev> <455764.rc2609065162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455764#discussion_r2610952702
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -38,25 +38,30 @@ let
> [...]
> +              buildPythonPackage.override { stdenv = customStdenv; } { }
> +          '' (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
> +        else
> +          f args
> +      )
> +      // {
> +        # Preserve the effect of overrideStdenvCompat when calling `buildPython*.override`.
> +        override = lib.mirrorFunctionArgs f.override (newArgs: overrideStdenvCompat (f.override newArgs));

Update: Just realize that the current implementation won't drop the warning after overriding due to Nix evaluating attribute names strictly (See issue NixOS/nix#4090). For such an attribute-wide warning, preserving the `overrideStdenvCompat` effect after overriding is more reasonable.

To be able to remediate warnings/errors by overriding, we need to attach the error to a separated attribute (e.g. `assertion-holder`) and keep the overrider clean.
