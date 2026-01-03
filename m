From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: delete unreproducible __pycache__
Date: Sat, 03 Jan 2026 18:19:48 +0000
Message-ID: <471170.rc2659067769@nixpkgs.nixlore.dev>
In-Reply-To: <471170.patch.e38446f1750f@nixpkgs.nixlore.dev>
References: <471170@nixpkgs.nixlore.dev> <471170.patch.e38446f1750f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471170#discussion_r2659067769
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
> @@ -69,6 +69,13 @@ python3Packages.buildPythonApplication rec {
> [...]
>    '';
>  
> +  # HACK: To get rid of unreproducible __pycache__ created by pythonImportsCheck.
> +  # See https://github.com/NixOS/nixpkgs/issues/469081
> +  deletePycachePhase = ''
> +    find $out/lib -type d -name __pycache__ -prune -exec rm -vr {} \;
> +  '';
> +  postPhases = [ "deletePycachePhase" ];

adding a new phase seems pretty unusual, I think most packages would use a hook instead - in this case I think `postInstall` would work since `pythonImportsCheck` runs in the `installPhase`?
