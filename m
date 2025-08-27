From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virglrenderer: refactor; add myself as maintainer
Date: Wed, 27 Aug 2025 03:20:48 +0000
Message-ID: <432171.rc2302738668@nixpkgs.nixlore.dev>
In-Reply-To: <432171.rc2301860497@nixpkgs.nixlore.dev>
References: <432171@nixpkgs.nixlore.dev> <432171.rc2301860497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432171#discussion_r2302738668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -34,36 +34,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    mesonFlags = [
>      (lib.mesonBool "video" vaapiSupport)
>      (lib.mesonBool "venus" vulkanSupport)
> -  ]
> -  ++ lib.optionals nativeContextSupport [
> -    (lib.mesonOption "drm-renderers" "amdgpu-experimental,msm")
> +    (lib.mesonOption "drm-renderers" (

Unfortunate side effect but yes it was intentional.
