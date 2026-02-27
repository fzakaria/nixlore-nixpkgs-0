From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Fri, 27 Feb 2026 19:41:31 +0000
Message-ID: <494876.rc2865906803@nixpkgs.nixlore.dev>
In-Reply-To: <494876.patch.b2113b498e84@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.patch.b2113b498e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2865906803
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

I'm not convinced that we should introduce more thin wrappers in `lib.cli`. It makes sense to have a variant of each function where one returns a list, and another that returns a string of shell-escaped arguments, but we should be careful about adding more surface area to `lib.cli`'s API, especially when what we're adding doesn't meaningfully increase abstraction.

I agree that in some cases it can be useful to not shell-escape arguments when pasting argument lists into shell scripts, but in edge cases like these, it makes sense to expect the caller to know what they're doing and have them serialize the argument list manually. Especially when it's just `toString`.
