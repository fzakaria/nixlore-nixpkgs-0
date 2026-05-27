From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Wed, 27 May 2026 14:34:11 +0000
Message-ID: <518539.rc3311516155@nixpkgs.nixlore.dev>
In-Reply-To: <518539.patch.038cfd576db0@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev> <518539.patch.038cfd576db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539#discussion_r3311516155
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -39,6 +39,52 @@ let
> [...]
> +  inherit (lib)
> +    findFirst
> +    isString
> +    optional
> +    optionals
> +    ;
> +
> +  cmakeFlags' = optionals (stdenv.hostPlatform != stdenv.targetPlatform) (

Perhaps this variable would be better named crossCmakeFlags from the beginning?
