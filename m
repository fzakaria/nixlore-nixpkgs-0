From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: optionally expose botan-test and test vectors
Date: Sat, 15 Nov 2025 13:14:36 +0000
Message-ID: <460893.rc2529881292@nixpkgs.nixlore.dev>
In-Reply-To: <460893.patch.dc52cea1cdfb@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev> <460893.patch.dc52cea1cdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893#discussion_r2529881292
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
> @@ -156,10 +160,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  postInstall = ''
> -    cd "$out"/lib/pkgconfig
> -    ln -s botan-*.pc botan.pc || true
> -  '';
> +  postInstall =
> +    lib.optionals exposeSelftests ''

It's optionalString not optionals, right?
