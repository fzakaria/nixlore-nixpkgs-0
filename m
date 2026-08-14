From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.jupyterlab: 4.5.10 -> 4.6.3
Date: Fri, 14 Aug 2026 16:43:57 +0000
Message-ID: <533165.rc3785613880@nixpkgs.nixlore.dev>
In-Reply-To: <533165.rc3785423103@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev> <533165.rc3785423103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165#discussion_r3785613880
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -16,80 +23,112 @@
> [...]
> -  makeWrapperArgs = [
> -    "--set"
> -    "JUPYTERLAB_DIR"
> -    "$out/share/jupyter/lab"
> -  ];
> +  preFixup = ''
> +    makeWrapperArgs+=(--set JUPYTERLAB_DIR "$out/share/jupyter/lab")
> +  '';

I made a PR just with this change, because jupyterlab is broken on master without it: https://github.com/NixOS/nixpkgs/pull/552703
