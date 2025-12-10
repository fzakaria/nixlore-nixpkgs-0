From: "Dillonb" <Dillonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.36.177 -> 0.39.26
Date: Wed, 10 Dec 2025 06:05:38 +0000
Message-ID: <469509.rc2605320864@nixpkgs.nixlore.dev>
In-Reply-To: <469509.patch.c2c9eb672a13@nixpkgs.nixlore.dev>
References: <469509@nixpkgs.nixlore.dev> <469509.patch.c2c9eb672a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469509#discussion_r2605320864
X-GitHub-Login: Dillonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -43,9 +41,11 @@ buildDotnetModule rec {
> [...]
>    nativeBuildInputs = [ jq ];
>  
> -  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # mono is not available on aarch64-darwin
> +  doCheck = true;
>  
> -  nativeCheckInputs = [ mono ];
> +  preCheck = ''
> +    export DOTNET_ROOT="${dotnet-runtime}/share/dotnet"

I am not sure why I needed this, but the tests don't run without it.
