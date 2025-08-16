From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildUBoot: switch to using lib.extendMkDerivation
Date: Sat, 16 Aug 2025 05:08:41 +0000
Message-ID: <434135.rc2280242488@nixpkgs.nixlore.dev>
In-Reply-To: <434135.patch.7a5c18d28b6e@nixpkgs.nixlore.dev>
References: <434135@nixpkgs.nixlore.dev> <434135.patch.7a5c18d28b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434135#discussion_r2280242488
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/build-uboot.nix b/pkgs/misc/uboot/build-uboot.nix
> @@ -0,0 +1,156 @@
> [...]
> +        bison
> +        flex
> +        installShellFiles
> +        (buildPackages.python3.withPackages (p: [
> +          p.libfdt
> +          p.setuptools # for pkg_resources
> +          p.pyelftools
> +        ]))

Why not `python3.pythonOnBuildForHost.withPackages`?
