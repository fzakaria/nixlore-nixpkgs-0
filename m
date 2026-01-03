From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: delete unreproducible __pycache__
Date: Sat, 03 Jan 2026 18:28:09 +0000
Message-ID: <471170.rc2659071710@nixpkgs.nixlore.dev>
In-Reply-To: <471170.patch.e38446f1750f@nixpkgs.nixlore.dev>
References: <471170@nixpkgs.nixlore.dev> <471170.patch.e38446f1750f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471170#discussion_r2659071710
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
> @@ -69,6 +69,13 @@ python3Packages.buildPythonApplication rec {
>      export HOME="$TEMPDIR"
>    '';
>  
> +  # HACK: To get rid of unreproducible __pycache__ created by pythonImportsCheck.
> +  # See https://github.com/NixOS/nixpkgs/issues/469081
> +  deletePycachePhase = ''
> +    find $out/lib -type d -name __pycache__ -prune -exec rm -vr {} \;

(kinda weird how `find` does not allow `-delete` on non-empty directories when searching, but it is what it is)
