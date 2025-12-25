From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 25 Dec 2025 09:51:57 +0000
Message-ID: <453904.rc2646810075@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2644552322@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2644552322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2646810075
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,266 @@
> [...]
> +        argsForFodInvalidation: pname: version:
> +        "${builtins.hashString "sha1" (builtins.toJSON argsForFodInvalidation)}-${pname}-${version}",
> +      # invalidate fod, if any of these derivation args change, see `enableAutoFodInvalidation`
> +      argNamesForFodInvalidation ? [
> +        "src"
> +        "dontUnpack"
> +        "buildPhase"
> +        "nativeBuildInputs"

You want the output hash to be stable (for caching), but you also want it to invalidate when dependencies change. (I.e. security fixes) These are somewhat contradictory goals. 

A proper FOD should be independent of its build-time dependencies.
The same output hash should be achievable with different tool versions.

I'm personally more leaning towards handling FODs more like normal derivations, which invalidate on any input change. But we could draw this line somewhere else. do we have any nixpkgs guidelines (even unwritten ones) on this?
