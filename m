From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:42:53 +0000
Message-ID: <439258.rc2359675357@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359675357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -82,6 +83,8 @@ in
>  
>        ghc963Binary = callPackage ../development/compilers/ghc/9.6.3-binary.nix { };
>  
> +      ghc966Binary = callPackage ../development/compilers/ghc/9.6.6-binary.nix { };

I think we should clarify that this is not a normal bindist and call this e.g. `ghc966DebianBinary` for clarity. This also frees us from packaging the `.deb` and bindists in the same derivation if we want to package official 9.6.6 bindists later.
