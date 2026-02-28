From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sat, 28 Feb 2026 23:22:02 +0000
Message-ID: <494876.rc2868010584@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865934599@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865934599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2868010584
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

Sounds good to me.
