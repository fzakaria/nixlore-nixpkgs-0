From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Fri, 17 Oct 2025 06:41:47 +0000
Message-ID: <452540.rc2438565099@nixpkgs.nixlore.dev>
In-Reply-To: <452540.rc2437617401@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev> <452540.rc2437617401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#discussion_r2438565099
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -0,0 +1,512 @@
> [...]
> +        name
> +        enable
> +        builtin
> +        propagatedBuildInputs
> +        testPaths
> +        wrapperBins
> +        ;
> +    };

I wasn't sure initially how wild should I go with this reform, but you are right. I made it inline. I prefer to keep the `rec` near `buildPythonPackage`, as `passthru` is used via this `rec` in many other places in the derivation.

Ideally `buildPython{Package,Application}` would have supported the `(finalAttrs: {})` function argument like `stdenv.mkDerivation`. Keeping the code as it is will make it easier to transition to the function pattern - only `version` and `passthru` will have to be prefixed with `finalAttrs.` and `finalAttrs.finalPackage.` respectively.
