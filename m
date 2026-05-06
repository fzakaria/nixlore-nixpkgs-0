From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 06 May 2026 23:27:47 +0000
Message-ID: <514306.rc3198110867@nixpkgs.nixlore.dev>
In-Reply-To: <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3198110867
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -49,46 +54,50 @@
> [...]
> -  pythonRelaxDeps = [
> -    "websockets"
> -    "typer"
> +  patches = [
> +    (replaceVars ./version.patch {
> +      inherit (finalAttrs) version;
> +    })
> +  ];

```nix
subtituteInPlace pyproject.toml \
  --replace-fail \
    'default-version = "3.6.24+nogit"' \
    'default-version = "${finalAttrs.version}"'
```
This is easier to maintain.
