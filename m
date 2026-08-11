From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 00:09:05 +0000
Message-ID: <551178.rc3754363467@nixpkgs.nixlore.dev>
In-Reply-To: <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754363467
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -62,6 +63,18 @@ rec {
>    };
>  
>    # CI jobs
> +  nixpkgs-config-tests =
> +    pkgs.runCommand "nixpkgs-config-tests"
> +      {
> +        nativeBuildInputs = [ pkgs.nix-unit ];

Nit: we may as well[^1] add a `nixpkgs = nixpkgsFilesSrc` drv-attr here, so that the buildscript can use a `"$nixpkgs"` shell variable instead of needing to interpolate the `${nixpkgsFilesSrc}` nix expression.

[^1]: Putting shell-quotes around an interpolated value is also a pet-peeve of mine. It gives the false impression of a safely quoted string, without actually handling edge cases. Derivation attrs as shell variables or using tools like `escapeShellArg` are robust alternatives. Or if the value is known to be safe, we can usually interpolate without the quotes.
