From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: 0.203.1 -> 1.7.2
Date: Fri, 26 Dec 2025 10:40:07 +0000
Message-ID: <474280.rc2648012609@nixpkgs.nixlore.dev>
In-Reply-To: <474280.patch.7753a031f612@nixpkgs.nixlore.dev>
References: <474280@nixpkgs.nixlore.dev> <474280.patch.7753a031f612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474280#discussion_r2648012609
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -86,14 +106,17 @@ buildPythonPackage rec {
> [...]
>      tomli-w
>      uv
>    ];
>  
> +  preInstallCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +

```suggestion
```
Why is this needed? There is already `writableTmpDirAsHomeHook` in `nativeCheckInputs`. Isn't it enough?
