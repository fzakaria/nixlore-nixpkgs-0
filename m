From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: simplify overrideStdenvCompat and add nested-override support
Date: Thu, 11 Dec 2025 04:13:50 +0000
Message-ID: <455764.rc2609065162@nixpkgs.nixlore.dev>
In-Reply-To: <455764.patch.553a6c3d3a18@nixpkgs.nixlore.dev>
References: <455764@nixpkgs.nixlore.dev> <455764.patch.553a6c3d3a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455764#discussion_r2609065162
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

Now I recall why I decided to "drop the effect" upon `override` call. That was meant to be a remediation for downstream users.

Have you encountered some breakage in the previous implementation?

I recognize that such design was fragile, but we could make it more persistent by checking if `stdenv` is overridden:

```suggestion
        # Drop the effect of overrideStdenvCompat
        # when calling `buildPython*.override` to override `stdenv`
        # as a remediation for down-stream users.
        override = lib.mirrorFunctionArgs f.override (
          newArgs:
          let
            fOverridden = overrideStdenvCompat (f.override newArgs);
            remediateArgs =
              args:
              if lib.isFunction args then
                finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
              else
                removeAttrs args [ "stdenv" ];
          in
          if (lib.toFunction newArgs { }) ? stdenv then
            lib.mirrorFunctionArgs fOverridden (args: fOverridden (remediateArgs args))
            // {
              override = lib.mirrorFunctionArgs fOverridden.override (newArgs: overrideStdenvCompat (fOverridden.override newArgs));
            }
          else
            fOverridden
        );
```
