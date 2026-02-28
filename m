From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sat, 28 Feb 2026 23:21:17 +0000
Message-ID: <494876.rc2868010058@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865906803@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865906803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2868010058
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -251,6 +251,67 @@
> [...]
> +
> +    ```nix
> +    lib.cli.toCommandLineString { } { seed = ''"$(( RANDOM % 256 ))"''; }
> +    => "--seed \"$(( RANDOM % 256 ))\""
> +    ```
> +    :::
> +  */
> +  toCommandLineString = optionFormat: attrs: toString (lib.cli.toCommandLine optionFormat attrs);

There are probably any number of wrappers that we could add, so we should draw a line in the sand. Just to clarify, I added the shell wrapper because it was already a convention set by `toGNUCommandLine` (i.e. the old set of functions), and because (escaped) insertion into shell scripts was the most common use case. For any remaining cases, it's safe to assume that the caller can figure it out without using a wrapper function.
