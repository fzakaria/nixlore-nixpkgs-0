From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: delete unreproducible __pycache__
Date: Mon, 05 Jan 2026 11:13:55 +0000
Message-ID: <471170.rc2661144837@nixpkgs.nixlore.dev>
In-Reply-To: <471170.rc2659067769@nixpkgs.nixlore.dev>
References: <471170@nixpkgs.nixlore.dev> <471170.rc2659067769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471170#discussion_r2661144837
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

Huh, there's some comments suggesting otherwise (e.g. in `pkgs/development/python-modules/proton-vpn-api-core/default.nix`) but I guess that's wrong/outdated then. OK!
