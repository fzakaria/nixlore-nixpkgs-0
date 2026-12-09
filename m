From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 16:16:58 +0000
Message-ID: <599710.rc4859719930@nixpkgs.nixlore.dev>
In-Reply-To: <599710.rc4854917049@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev> <599710.rc4854917049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#discussion_r4859719930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -25,7 +25,10 @@ python3Packages.buildPythonApplication rec {
>      setuptools
>    ];
>  
> -  nativeBuildInputs = lib.optionals withShellFiles [
> +  nativeBuildInputs = [
> +    python3Packages.pyprojectVersionPatchHook
> +  ]

https://github.com/NixOS/nixpkgs/pull/586294
