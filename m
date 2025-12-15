From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:13:35 +0000
Message-ID: <470777.rc2620867655@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.5f09744a7119@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.5f09744a7119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620867655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -28,11 +30,7 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  nativeCheckInputs = [ pytest ];
> -  # ignore tests which call to remote host
> -  checkPhase = ''
> -    pytest -k 'not truecase'
> -  '';
> +  doInstallCheck = false;

```suggestion
  doCheck = false;
```
