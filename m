From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Fri, 27 Feb 2026 19:49:21 +0000
Message-ID: <494876.rc2865934599@nixpkgs.nixlore.dev>
In-Reply-To: <494876.patch.b2113b498e84@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.patch.b2113b498e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2865934599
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

There is no "standard" way to parse or serialize command line arguments.
GNU-style argument parsing is the closest thing to a common convention, but even then, there is a lot of inconsistency between argument parsers that took inspiration from GNU `getopt`, and even the regular GNU parsers introduce some annoying ambiguity.
I can go into more detail if you'd like, but overall I'm against adding this function.
