From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppPlanc: fixed build
Date: Tue, 19 Aug 2025 07:54:09 +0000
Message-ID: <434525.rc2284437324@nixpkgs.nixlore.dev>
In-Reply-To: <434525.rc2283990298@nixpkgs.nixlore.dev>
References: <434525@nixpkgs.nixlore.dev> <434525.rc2283990298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434525#discussion_r2284437324
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2454,6 +2454,22 @@ let
> [...]
> +        preConfigure = ''
> +          mkdir -p src/build/hwloc-prefix/src
> +          ln -s ${hwlocSrc} src/build/hwloc-prefix/src/hwloc-2.12.1.tar.gz
> +        '';
> +        nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.cmake pkgs.which ];
> +        buildInputs = attrs.buildInputs ++ [ pkgs.hdf5.dev ];
> +      });
> +

This results in:

```
-- verifying file...
       file='/build/RcppPlanc/src/build/hwloc-prefix/src/hwloc-2.12.1.tar.gz'
make[2]: Leaving directory '/build/RcppPlanc/src/build'
[ 23%] Built target detect_blas
-- SHA256 hash of
    /build/RcppPlanc/src/build/hwloc-prefix/src/hwloc-2.12.1.tar.gz
  does not match expected value
    expected: 'ffa02c3a308275a9339fbe92add054fac8e9a00cb8fe8c53340094012cb7c633'
      actual: '38a90328bb86259f9bb2fe1dc57fd841e111d1e6358012bef23dfd95d21dc66b'
-- File already exists but hash mismatch. Removing...
```

looking at the expression for `hwloc`, a `bz2` file gets downloaded: https://github.com/NixOS/nixpkgs/blob/19a07958964cea03b3c123e299bf59b437ec8760/pkgs/by-name/hw/hwloc/package.nix#L23 

could this be the source of the disparity?
