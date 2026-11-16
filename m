From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: use mcp_1
Date: Mon, 16 Nov 2026 12:24:14 +0000
Message-ID: <588970.rc4585667774@nixpkgs.nixlore.dev>
In-Reply-To: <588970.patch.35b1eaa294ff@nixpkgs.nixlore.dev>
References: <588970@nixpkgs.nixlore.dev> <588970.patch.35b1eaa294ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588970#discussion_r4585667774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2589,7 +2589,16 @@ with pkgs;
> [...]
> +      pythonPackages = python3Packages.overrideScope (
> +        final: prev: {
> +          # semgrep is incompatible with mcp v2
> +          mcp = final.mcp_1;
> +        }
> +      );
> +    in
> +    pythonPackages.toPythonApplication pythonPackages.semgrep;

I think it would be better to move this to by-name, otherwise looks fine to me
