From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeebsd: Fix cross compilation
Date: Sat, 01 Nov 2025 01:05:12 +0000
Message-ID: <456250.rc2483021651@nixpkgs.nixlore.dev>
In-Reply-To: <456250.patch.a22c426f6083@nixpkgs.nixlore.dev>
References: <456250@nixpkgs.nixlore.dev> <456250.patch.a22c426f6083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456250#discussion_r2483021651
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix
> @@ -30,6 +31,16 @@ mkDerivation {
> [...]
>    ++ extraSrc;
>  
> +  patches = [
> +    # https://github.com/freebsd/freebsd-src/pull/1882
> +    (fetchpatch {
> +      name = "freebsd-rtld-use-nonstring-attribute.patch";
> +      url = "https://github.com/freebsd/freebsd-src/pull/1882/commits/650800993deb513dc31e99ef5cdecd50ee70bb04.diff";
> +      hash = "sha256-V9jDE/5Fu6hLIzlG1e6AqLnGwlzW2OjonyUgvSVtm58=";

I'm surprised that this hash is not the same as the one above?
