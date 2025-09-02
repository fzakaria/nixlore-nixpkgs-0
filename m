From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Tue, 02 Sep 2025 01:40:46 +0000
Message-ID: <433247.rc2314739949@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2314739949
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,301 @@
> [...]
> +  # On Darwin, the default stdenv's libcxx comes from LLVM 19. To prevent compat
> +  # issues with deps, we need to use the same version in our LLVM 20 stdenv.
> +  llvmPackages = llvmPackages_20;
> +  stdenv =
> +    let
> +      stdenv' = llvmPackages.stdenv;
> +    in
> +    if stdenv'.cc.libcxx != null then overrideLibcxx stdenv' else stdenv';

I had to explicitly override the stdenv's libcxx here for Darwin as it defaulted to libcxx 20, which runs into some ABI compatibility issues with dependencies that use the default stdenv's libcxx 19.
