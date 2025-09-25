From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 25 Sep 2025 07:44:11 +0000
Message-ID: <445078.rc2378074936@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.2f5527cbd59d@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.2f5527cbd59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2378074936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libigl/package.nix b/pkgs/by-name/li/libigl/package.nix
> @@ -20,6 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      mkdir -p $out/include
>      cp -r include/igl $out/include
> +    rm -rf $out/include/igl/opengl

Are those installed on all platforms? If only on darwin I would rather make this conditional than using -f
