From: "bresilla" <bresilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rerun: add C++ SDK support, build librerun_c from source
Date: Tue, 04 Nov 2025 15:25:22 +0000
Message-ID: <457945.rc2490962477@nixpkgs.nixlore.dev>
In-Reply-To: <457945.rc2487904180@nixpkgs.nixlore.dev>
References: <457945@nixpkgs.nixlore.dev> <457945.rc2487904180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457945#discussion_r2490962477
X-GitHub-Login: bresilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -155,6 +166,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      cp "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/librerun_c.a" $out/lib/
> +    fi
> +
> +    # Install CMake config files
> +    mkdir -p $dev/lib/cmake/rerun_sdk
> +    cp $src/rerun_cpp/CMakeLists.txt $dev/lib/cmake/rerun_sdk/
> +    cp $src/rerun_cpp/Config.cmake.in $dev/lib/cmake/rerun_sdk/
> +    cp $src/rerun_cpp/download_and_build_arrow.cmake $dev/lib/cmake/rerun_sdk/

Yes. Well, I'll test with `make install` and if works, then I'll submit the change - once I am back at my computer 😁😁
