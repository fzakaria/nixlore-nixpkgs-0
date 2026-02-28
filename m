From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sat, 28 Feb 2026 01:18:46 +0000
Message-ID: <494876.rc2866827555@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865934599@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865934599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2866827555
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

> There is no "standard" way to parse or serialize command line arguments.

Yes. The term "standard" in `toCommandLineStandard` is the most accurate single-word term I could think of to represent "an opinionated and common `lib.cli.toCommandLine` instantiation". Rather than being a "standard", as in adhering to some specification like the GNU variants, this opinionated variant covers AFAICT the behavior of most CLIs in order to reduce duplicated boilerplate and subtle implementation bugs. Feel free to propose a better term.

> GNU-style argument parsing is the closest thing to a common convention, but even then, there is a lot of inconsistency between argument parsers that took inspiration from GNU `getopt`, and even the regular GNU parsers introduce some annoying ambiguity. I can go into more detail if you'd like, but overall I'm against adding this function.

[I understand and fully agree with the general and unopinionated `toCommandLine` function](https://github.com/NixOS/nixpkgs/pull/404233#pullrequestreview-3362646980) from commit 73e8a483e6ba ("lib/cli: add toCommandLine"). I am simply advocating for a more feature-complete `lib.cli` interface to avoid implementing the same functionality across the ecosystem.
