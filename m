From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 10 Aug 2026 20:41:19 +0000
Message-ID: <547171.rc3753203683@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3739118462@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3739118462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3753203683
X-GitHub-Login: prescientmoon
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

I got it to not use `--impure` by reading the contents of `jsonify.nix` beforehand inside the Python script and string interpolating it into the expression to be evaluated. Perhaps a bit hacky, but oh well...
