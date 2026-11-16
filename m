From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: use mcp_1
Date: Mon, 16 Nov 2026 12:45:35 +0000
Message-ID: <588970.rc4585876607@nixpkgs.nixlore.dev>
In-Reply-To: <588970.rc4585667774@nixpkgs.nixlore.dev>
References: <588970@nixpkgs.nixlore.dev> <588970.rc4585667774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588970#discussion_r4585876607
X-GitHub-Login: squat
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

Nice, I'll migrate. Indeed, it's annoying to maintain package-specific overrides in the all-packages.nix
