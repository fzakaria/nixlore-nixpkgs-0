From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytensor: fix test_tri_nonconcrete failure with JAX 0.8.2
Date: Tue, 30 Dec 2025 09:15:46 +0000
Message-ID: <475211.rc2652571795@nixpkgs.nixlore.dev>
In-Reply-To: <475211.patch.c04cd150ac9c@nixpkgs.nixlore.dev>
References: <475211@nixpkgs.nixlore.dev> <475211.patch.c04cd150ac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475211#discussion_r2652571795
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
> @@ -80,6 +90,7 @@ buildPythonPackage rec {
>  
>    # Ensure that the installed package is used instead of the source files from the current workdir
>    preCheck = ''
> +    mkdir -p $HOME/.pytensor

this is not necessary in next version of pytensor @GaetanLepage feel free to pull https://github.com/pymc-devs/pytensor/pull/1805 into https://github.com/NixOS/nixpkgs/pull/474390
