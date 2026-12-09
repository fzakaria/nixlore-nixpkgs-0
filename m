From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 10:18:15 +0000
Message-ID: <599710.rc4854917049@nixpkgs.nixlore.dev>
In-Reply-To: <599710@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#discussion_r4854917049
X-GitHub-Login: thiagokokada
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

Can you explain to me why this is needed now?
