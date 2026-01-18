From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] treewide: remove superfluous pythonOlder "3.8"
Date: Sun, 18 Jan 2026 00:09:20 +0000
Message-ID: <481065.rc2701880011@nixpkgs.nixlore.dev>
In-Reply-To: <481065.patch.46b83ef089a4@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev> <481065.patch.46b83ef089a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065#discussion_r2701880011
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dt-schema/package.nix b/pkgs/by-name/dt/dt-schema/package.nix
> @@ -16,22 +15,10 @@ let
> [...]
> -              importlib-resources
> -              pkgutil-resolve-name
> -            ]
> -          );
> +        propagatedBuildInputs = with self; [
> +          attrs
> +          pyrsistent
> +        ];

Need to look into this after, because it seems that it might not be needed any longer:
- https://github.com/devicetree-org/dt-schema/issues/108
- https://github.com/devicetree-org/dt-schema/issues/109
