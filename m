From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:06:17 +0000
Message-ID: <481927.rc2712987636@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2712987636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +      type = types.listOf types.str;
> +      description = "Command line arguments passed to Gunicorn server.";
> +      default = [
> +        "--workers=4"
> +        "--max-requests=1200"
> +        "--max-requests-jitter=50"
> +        "--log-level=error"
> +      ];

This should be set in config via options.services.pdfding.gunicorn.extraArgs.default to not have to repeat this when adding one argument. It can then be replaced with mkForce
