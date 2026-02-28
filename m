From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sat, 28 Feb 2026 16:01:26 +0000
Message-ID: <494876.rc2867598358@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865934599@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865934599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2867598358
X-GitHub-Login: lukaswrz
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

> this opinionated variant covers AFAICT the behavior of most CLIs in order to reduce duplicated boilerplate and subtle implementation bugs

As I mentioned in the original `toCommandLine` PR:

> users of `toCommandLine` should, if the program they're using doesn't support regular GNU-style option parsing, just explicitly write the option format from scratch, which is usually just about 4 lines of code, because it would encourage them to put some amount of thought into the nuances that a particular argument parser may have, since the behaviors of many homegrown ones are all over the place.

But I can see what you're going for. I've drafted a PR that might do what you're looking for: #495240
