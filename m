From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: simplify overrideStdenvCompat and add nested-override support
Date: Thu, 11 Dec 2025 15:44:49 +0000
Message-ID: <455764.rc2611098909@nixpkgs.nixlore.dev>
In-Reply-To: <455764.rc2609065162@nixpkgs.nixlore.dev>
References: <455764@nixpkgs.nixlore.dev> <455764.rc2609065162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455764#discussion_r2611098909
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

Update: Unfortunately, I cannot make it work. the override function seems to be called implicitly somewhere.

In addition, the overriding of `buildPythonPackage` always happen before it receives arguments, regardless of the order in the expression. We probably need to remediate via `pkg.config` instead.
