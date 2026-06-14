From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pickleshare: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sun, 14 Jun 2026 09:53:29 +0000
Message-ID: <529269.rc3409349341@nixpkgs.nixlore.dev>
In-Reply-To: <529269.rc3408300707@nixpkgs.nixlore.dev>
References: <529269@nixpkgs.nixlore.dev> <529269.rc3408300707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529269#discussion_r3409349341
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
> @@ -2,27 +2,32 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "87683d47965c1da65cdacaf31c8441d12b8044cdec9aca500cd78fc2c683afca";

These hash format changes don't cause any rebuilds. I think it would be better to do them in a semi-automatic treewide, instead of bothering with them every time we migrate a package to pyproject.
