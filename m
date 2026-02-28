From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sat, 28 Feb 2026 17:27:42 +0000
Message-ID: <494876.rc2867682112@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865934599@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865934599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2867682112
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -251,6 +251,67 @@
> [...]
> +      formatArg ? lib.generators.mkValueStringDefault { },
> +      isLong ? optionName: builtins.stringLength optionName > 1,
> +      sep ? null,
> +    }:
> +    lib.cli.toCommandLine (name: {
> +      inherit explicitBool formatArg sep;
> +      option = "-${lib.optionalString (isLong name) "-"}${name}";
> +    });

> I can see what you're going for. I've drafted a PR that might do what you're looking for: #495240

Parametrizing the `toCommandLineGNU` function instead of adding a new `toCommandLineStandard` function sounds great because it avoids the future tendency to add more `toCommandLineStandard2` functions.

Upon reconsideration and based on the desired lack of a truly universal and standardized CLI format, does it even make sense to have `toCommandLineGNU` as a `toCommandLine` instantiation? In that sense, `toCommandLineGNU` could already be considered as `toCommandLineStandard1` and my proposed `toCommandLineStandard` would just be yet another `toCommandLineStandard2`.

However, unlike `toCommandLineStandard` or `toCommandLineStandard2`, `toCommandLineGNU` refers to the partially ambiguous GNU standard, which is better than the totally ambiguous and undefined `toCommandLineStandard` "standard". At least, the POSIX and GNU standards imply the potential use of `-`, `--`, `=`, and ` ` constructs.

Consequently, I would be fine with dropping my newly proposed `toCommandLineStandard` function (`[PATCH 2/2] lib/cli: add toCommandLineStandard{,Shell,String}`) in favor of further parametrizing `toCommandLineGNU` in https://github.com/NixOS/nixpkgs/pull/495240. The https://github.com/NixOS/nixpkgs/pull/495240 implementation also LGTM. If we agree on this, I can drop `[PATCH 2/2] lib/cli: add toCommandLineStandard{,Shell,String}` from this PR and formally approve https://github.com/NixOS/nixpkgs/pull/495240.
