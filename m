From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] faugus-launcher: 2.5.4 -> 2.5.7, cleanup
Date: Thu, 05 Nov 2026 01:56:16 +0000
Message-ID: <583394.rc4475681258@nixpkgs.nixlore.dev>
In-Reply-To: <583394.rc4475614596@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev> <583394.rc4475614596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394#discussion_r4475681258
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -53,36 +64,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  doCheck = false;
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> -      --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
> -      --set LD_PRELOAD "libgamemode.so:$LD_PRELOAD"
> -      --set LD_LIBRARY_PATH "${lib.getLib gamemode}/lib:$LD_LIBRARY_PATH"
> +      --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:${python3Packages.makePythonPath finalAttrs.passthru.dependencies}"

I think if we change this to a postFixup we can use the same pattern as amethyst.
