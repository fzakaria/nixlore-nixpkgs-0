From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:29:32 +0000
Message-ID: <439258.rc2359611941@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359611941
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +
> +  ghcBinDists = {
> +    # Binary distributions for the default libc (e.g. glibc, or libSystem on Darwin)
> +    # nixpkgs uses for the respective system.
> +    defaultLibc = {
> +      powerpc64-linux = {
> +        variantSuffix = "";
> +        # Upstream doesn't release bindists for big-endian POWER anymore

Please clarify that debian does not provide a bindist tarball, but we are repackaging their package.
