From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x265: fix build with structuredAttrs, clean up
Date: Mon, 22 Dec 2025 17:25:00 +0000
Message-ID: <471512.rc2640625237@nixpkgs.nixlore.dev>
In-Reply-To: <471512.rc2639252837@nixpkgs.nixlore.dev>
References: <471512@nixpkgs.nixlore.dev> <471512.rc2639252837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471512#discussion_r2640625237
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
> @@ -128,46 +126,49 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "CROSS_COMPILE_ARM64" stdenv.hostPlatform.isAarch64)
>    ];
>  
>    preConfigure =
>      lib.optionalString multibitdepthSupport ''
> -      cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
> -      cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
> +      cmake -B build-10bits "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}" "''${cmakeStaticLibFlags[@]}"

With `__structuredAttrs = false` (implict), `$cmakeFlags` will just be a (space separated) string, but with `__structuredAttrs = true` it is an array. If we don't make this change, we only get the first element of that array. And if we don't put quotes around it elements of the array might be split on their internal spaces. Conversely, the change is backwards compatible since `${cmakeFlags[@]}` is just the same as `${cmakeFlags}` if it is a string.
