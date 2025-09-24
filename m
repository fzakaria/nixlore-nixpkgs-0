From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Wed, 24 Sep 2025 14:43:35 +0000
Message-ID: <440070.rc2376050179@nixpkgs.nixlore.dev>
In-Reply-To: <440070@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#discussion_r2376050179
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7498,8 +7498,10 @@ with pkgs;
> [...]
>  
> -  draco = callPackage ../development/libraries/draco {
> -    tinygltf = callPackage ../development/libraries/draco/tinygltf.nix { };
> +  draco = callPackage ../by-name/dr/draco/package.nix {
> +    # Inline tinygltf v2.8.7. As discussed in #228937 and #239641, it is a
> +    # header-only library and upgrading it to 2.8.8 breaks the draco build.
> +    tinygltf = callPackage ../by-name/dr/draco/tinygltf.nix { };
>    };

Even if inlined, this can still be put inside `package.nix`. Let's remove the entry from `all-packages.nix`.
