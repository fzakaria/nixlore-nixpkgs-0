From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:14:16 +0000
Message-ID: <446056.rc2379509995@nixpkgs.nixlore.dev>
In-Reply-To: <446056.patch.fb8d932c8622@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev> <446056.patch.fb8d932c8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#discussion_r2379509995
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -105,6 +105,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  #  * https://github.com/ghostty-org/ghostty/discussions/8676
> +  #
> +  # Although Ghostty seems to build fine for most people (including Ofborg!)
> +  # with 32 logical cores or fewer, let's veer on the safe side and use 24
> +  # cores, which is still plenty enough.
> +  preConfigure = ''
> +    local maxCores=24
> +    local limitCoresFlag="-j$((NIX_BUILD_CORES > maxCores ? maxCores : NIX_BUILD_CORES))"

```suggestion
    if [[ $NIX_BUILD_CORES -gt 24 ]]; then
      export NIX_BUILD_CORES=24
    fi
    local limitCoresFlags="-j$NIX_BUILD_CORES"
```
I think this would be a better way 1) because it looks nicer 2) I think it gets the point slightly across better and 3) (most important) *Zig's hooks should 100% be passing `-j` and using this already*. [Ninja does this for example](https://github.com/NixOS/nixpkgs/blob/858310f86722b2dc0ed6b11819264e59046925ff/pkgs/by-name/ni/ninja/setup-hook.sh#L13-L15)

So once that's fixed - I'll make a PR if you don't - directly overriding `NIX_BUILD_CORES` like this should Just Work
