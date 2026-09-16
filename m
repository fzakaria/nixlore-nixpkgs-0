From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 16 Sep 2026 21:09:22 +0000
Message-ID: <470035.rc4030804525@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r4030804525
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,323 @@
> [...]
> +    # We eval because flags is separated as shell-escaped strings.
> +    # We can't just split by space because it may contain escaped spaces,
> +    # so we just let bash handle it.
> +    # NOTE: We prepend, so that flags we set manually override what the build script does.
> +    eval "prependToVar cmakeFlags $flags"
> +
> +    # Remove the install prefix flag
> +    cmakeFlags=(''${cmakeFlags[@]/-DCMAKE_INSTALL_PREFIX=$NIX_BUILD_TOP\/source\/build\/install})

`cmake`'s `cmakeConfigurePhase` prepends `-DCMAKE_INSTALL_PREFIX`.

https://github.com/NixOS/nixpkgs/blob/bc071daf4c377dd821398672fafe269d5c654ce8/pkgs/by-name/cm/cmake/setup-hook.sh#L26-L28

This line doesn't work as you commented, as you don't specify `-DCMAKE_INSTALL_PREFIX` in `cmakeFlags`, and there's no other hook adding such flag to `cmakeFlags`.

To prevent `cmakeConfigurePhase` from specifying `CMAKE_INSTALL_PREFIX`, you can set `{ dontAddPrefix = true; }`.
This is probably unneeded, since the package already builds.
