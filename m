From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: update/fix
Date: Tue, 28 Oct 2025 11:36:57 +0000
Message-ID: <456350.rc2469204381@nixpkgs.nixlore.dev>
In-Reply-To: <456350.rc2468690864@nixpkgs.nixlore.dev>
References: <456350@nixpkgs.nixlore.dev> <456350.rc2468690864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456350#discussion_r2469204381
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib3mf/package.nix b/pkgs/by-name/li/lib3mf/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DCMAKE_INSTALL_INCLUDEDIR=include/lib3mf"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=${placeholder "dev"}/include/lib3mf"

This is how one can refer to the output path (here, the «dev» output) of the package inside the Nix code of the same package. Inside builder Bash code one can just look at the `$dev` variable, but here `cmakeFlags` were filled at eval-time not build-time.
