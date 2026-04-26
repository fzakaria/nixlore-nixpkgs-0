From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Sun, 26 Apr 2026 20:26:14 +0000
Message-ID: <509573.rc3144109217@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3144109217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -50,30 +56,30 @@ stdenv.mkDerivation {
> [...]
> +    # Extra theories we want to build
> +    echo 'examples/formal-languages/context-free' >> tools/sequences/final-examples
> 
> -    bin/build ${kernelFlag}
> +    # We run `bin/build` twice to force HOL to generate `.hol/make-deps/*Theory.{sml,sig}.d` files
> +    # See https://github.com/HOL-Theorem-Prover/HOL/issues/1670 for more info
> +    bin/build ${kernelFlag} -j ''${jobs:-1}
> +    bin/build ${kernelFlag} -j ''${jobs:-1}

```suggestion
    bin/build ${kernelFlag} -j $NIX_BUILD_CORES
    bin/build ${kernelFlag} -j $NIX_BUILD_CORES
```
NIX_BUILD_CORES is always defined
