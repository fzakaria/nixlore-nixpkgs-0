From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Wed, 27 May 2026 03:23:55 +0000
Message-ID: <522847.rc3308222165@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3308222165
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -159,26 +162,25 @@ let
> [...]
> -      "--with-build-sysroot=${if targetPlatform.isDarwin then apple-sdk.sdkroot else "/"}"
>        # Same with the stdlibc++ headers embedded in the gcc output
>        "--with-gxx-include-dir=${placeholder "out"}/include/c++/${version}/"
>      ]
> +    ++ lib.optionals (!withoutTargetLibc && targetPlatform.isDarwin) [
> +      # Darwin requires using the SDK as the sysroot for `SDKROOT` to work correctly.
> +      "--with-sysroot=${appleSdk.sdkroot}"
> +    ]

Hey, if we're adding this, do we still need the separate `crossDarwin` inclusion of the `libcCross` sysroot? Not sure if it's really feasible to check, just may impact darwin cross compilation (e.g. `aarch64-darwin` -> `x86_64-darwin`)
