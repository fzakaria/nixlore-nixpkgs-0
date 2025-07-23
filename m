From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gmsh: 3.13.1 -> 3.14.0
Date: Wed, 23 Jul 2025 23:31:58 +0000
Message-ID: <426043.rc2226950028@nixpkgs.nixlore.dev>
In-Reply-To: <426043.patch.2de67f8be5de@nixpkgs.nixlore.dev>
References: <426043@nixpkgs.nixlore.dev> <426043.patch.2de67f8be5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426043#discussion_r2226950028
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
> @@ -32,6 +31,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-d5chRfQxcmAm1QWWpqRPs8HJXCElUhjWaVWAa4btvo0=";
>    };
>  
> +  nativeBuildInputs = [
> +    cmake
> +    gfortran
> +  ] ++ lib.optional enablePython python3Packages.pythonImportsCheckHook;

`&& stdenv.buildPlatform == stdenv.hostPlatform`, see `pkgs/development/interpreters/python/mk-python-derivation.nix`
