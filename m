From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sat, 08 Aug 2026 18:39:17 +0000
Message-ID: <547171.rc3741336570@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3739118462@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3739118462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3741336570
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

i don't know too much about the specifics of flakes' eval cache, but if that could make this faster, then making this conditional too as you suggested would sound sensible, yeah.
