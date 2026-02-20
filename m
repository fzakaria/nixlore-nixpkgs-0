From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:31:43 +0000
Message-ID: <455432.rc2831457834@nixpkgs.nixlore.dev>
In-Reply-To: <455432.patch.7150940d6e41@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev> <455432.patch.7150940d6e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831457834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11967,6 +11982,14 @@ self: super: with self; {
> [...]
>  
> +  plotly-bootstrap =
> +    (callPackage ../development/python-modules/plotly {
> +      kaleido = kaleido-bootstrap;
> +    }).overrideAttrs
> +      (oldAttrs: {
> +        pname = oldAttrs.pname + "-bootstrap";
> +      });

I would rather recommend to skip the optional tests that need kaleido than building multiple things multiple times.
