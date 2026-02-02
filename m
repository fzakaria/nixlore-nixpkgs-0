From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Mon, 02 Feb 2026 18:43:35 +0000
Message-ID: <485210.rc2755748772@nixpkgs.nixlore.dev>
In-Reply-To: <485210.patch.3f0d93e18b24@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev> <485210.patch.3f0d93e18b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#discussion_r2755748772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -324,18 +281,29 @@ let
> [...]
> +        inherit version src meta;
> +        pyproject = true;
> +
> +        sourceRoot = "${src.name}/packages/ak-guardian";
> +
> +        build-system = with final; [ hatchling ];
> +
> +        propagatedBuildInputs = with final; [ django ];

```suggestion
        dependencies = with final; [ django ];
```
