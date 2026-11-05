From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] faugus-launcher: 2.5.4 -> 2.5.7, cleanup
Date: Thu, 05 Nov 2026 02:09:28 +0000
Message-ID: <583394.rc4475769081@nixpkgs.nixlore.dev>
In-Reply-To: <583394.patch.c1ad92446701@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev> <583394.patch.c1ad92446701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394#discussion_r4475769081
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -53,49 +65,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    preFixup = ''
>      gappsWrapperArgs+=(
> -      --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
> -      --set LD_PRELOAD "libgamemode.so:$LD_PRELOAD"
> -      --set LD_LIBRARY_PATH "${lib.getLib gamemode}/lib:$LD_LIBRARY_PATH"
> +      --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:${python3Packages.makePythonPath finalAttrs.passthru.dependencies}"
> +      --prefix LD_PRELOAD : libgamemode.so
> +      --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"

Also forgot to mention if `gamemode` is optional I think it could also take this prefixes with it.
