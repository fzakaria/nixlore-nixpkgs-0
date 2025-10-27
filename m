From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 10:29:13 +0000
Message-ID: <455992.rc2465153648@nixpkgs.nixlore.dev>
In-Reply-To: <455992.rc2465039806@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev> <455992.rc2465039806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#discussion_r2465153648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
> @@ -38,16 +38,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
> -    "-DBUILD_AVX512=ON"
> +    (lib.cmakeBool "BUILD_AVX512" true)
> +
> +    # CMake 4 dropped support of versions lower than 3.5,
> +    # versions lower than 3.10 are deprecated.
> +    # https://github.com/NixOS/nixpkgs/issues/445447
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")

`master` still has `2.8.11` as its `cmake_minimum_required` (https://github.com/intel/hyperscan/blob/6718839e6bde0cea8dbd40d0d7ae382bda88ec3b/CMakeLists.txt#L1).
I switched to a `substituteInPlace` approach though.
