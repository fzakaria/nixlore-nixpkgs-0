From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 07 Aug 2026 22:21:06 +0000
Message-ID: <547171.rc3739118462@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.7341343b3e14@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.7341343b3e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3739118462
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
> @@ -0,0 +1,48 @@
> [...]
> +        evalCommand = ["--impure", "--expr", expr]
> +
> +    try:
> +        if args.verbose:
> +            evalCommand.append("--show-trace")
> +
> +        result = subprocess.run(
> +            ["nix", "eval", "--json", *evalCommand],

above we gated on `args.flake`, yet here we use v3 cli unconditionally?
this then maybe further raised the question for me, does CI here help test the out-of-the-box install scenario where such v3/flakes experimental features have not been enabled?
