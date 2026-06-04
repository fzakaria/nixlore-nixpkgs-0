From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 19:07:05 +0000
Message-ID: <527964.rc3358259762@nixpkgs.nixlore.dev>
In-Reply-To: <527964.patch.3a8fabbeddf9@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev> <527964.patch.3a8fabbeddf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#discussion_r3358259762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
> @@ -1 +1,15 @@
> [...]
> +}:
> +let
> +  rns = python3Packages.toPythonApplication python3Packages.rns;
> +in
> +rns.overridePythonAttrs (finalAttrs: {
> +  postFixup =
> +    let
> +      pythonPath = (finalAttrs.dependencies or [ ]) ++ [ python3Packages.lxmf ];

This has the same effect as setting `dontUsePythonCatchConflicts`.
