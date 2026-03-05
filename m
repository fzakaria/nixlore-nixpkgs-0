From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 18:36:02 +0000
Message-ID: <496253.rc2891567654@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2891567654
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,86 @@
> [...]
> -    '';
> -  in
> +    ''
> +    + countGrammarsCheck
> +  );
> +in
> +
> +runCommand "helix-wrapped"

I would take a look at other wrappers to see how they work. I highly recommend using `symlinkFarm` or `buildEnv` because they have more normally-shaped API for customization. `runCommand` is a pretty weird derivation builder TBH.

Examples:
https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/te/television/wrapper.nix
https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/id/idris2/wrapped.nix
https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/is/isle-portable/package.nix
