From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 11 Aug 2025 08:32:44 +0000
Message-ID: <430772.rc2266017725@nixpkgs.nixlore.dev>
In-Reply-To: <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2266017725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -84,6 +84,16 @@ stdenv.mkDerivation {
> [...]
> +    ln -s $out/lib/ycmd/ycm_core.cpython-[[:digit:]-][^[:space:]]*-gnu.so $out/lib/ycmd/ycm_core.so
> +    ## Note if YouCompleteMe Vim plugin complains with;
> +    ##
> +    ##   ImportError: Python version mismatch: module was compiled for Python 3.13, but the interpreter version is incompatible: 3.10.18
> +    ##
> +    ## ...  then set something similar to following in `programs.vim.extraConfig`;
> +    ##
> +    ##   let g:ycm_server_python_interpreter = "${python3.interpreter}"

We should probably write that into the longDescription, so that it is easier to discover.
