From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patchright: fix build by correcting pyproject.toml
Date: Tue, 28 Jul 2026 21:07:22 +0000
Message-ID: <546804.rc3669192738@nixpkgs.nixlore.dev>
In-Reply-To: <546804.patch.8599eac855a2@nixpkgs.nixlore.dev>
References: <546804@nixpkgs.nixlore.dev> <546804.patch.8599eac855a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546804#discussion_r3669192738
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
> @@ -18,15 +18,16 @@ buildPythonPackage (finalAttrs: {
> [...]
>    build-system = [ setuptools ];
>  
> -  dependencies = [
> -    playwright
> -    toml
> -  ];
> +  # Uses only builtin python packages. No external dependencies.
> +  dependencies = [ ];

If there are no deps then we don't need this. Or is it needed because of the patching?
