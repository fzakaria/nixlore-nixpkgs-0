From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpspeeder: fix crash
Date: Tue, 23 Dec 2025 16:02:46 +0000
Message-ID: <470619.rc2643652693@nixpkgs.nixlore.dev>
In-Reply-To: <470619.rc2643264167@nixpkgs.nixlore.dev>
References: <470619@nixpkgs.nixlore.dev> <470619.rc2643264167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470619#discussion_r2643652693
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpspeeder/package.nix b/pkgs/by-name/ud/udpspeeder/package.nix
> @@ -18,15 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    echo "const char *gitversion = \"${finalAttrs.version}\";" > git_version.h # From Makefile
> -    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$PWD"
> -  '';
> -
> -  nativeBuildInputs = [
> -    cmake
> +  buildInputs = [
> +    glibc.static

1. CMake shouldn't be used

https://github.com/wangyu-/UDPspeeder/blob/61b24a369700c3d8248dd18fa9a524b778741454/CMakeLists.txt#L1
> ```
> note: experimental
> ```

OR

("latest") https://github.com/wangyu-/UDPspeeder/blob/470b5d50bb4a91750cfe8bd31867b37dcdc7d7a4/CMakeLists.txt#L1-L3
> ```
> note: experimental
>       currently only used for generating `compile_commands.json` for clangd
>       to build this project, it's suggested to use `makefile` instead
> ```

2. The Makefile is configured for static link.
https://github.com/wangyu-/UDPspeeder/blob/61b24a369700c3d8248dd18fa9a524b778741454/makefile#L81-L85
