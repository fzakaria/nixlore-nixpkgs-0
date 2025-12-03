From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycuda: add maintainer and clean up
Date: Wed, 03 Dec 2025 23:30:21 +0000
Message-ID: <465047.rc2586928113@nixpkgs.nixlore.dev>
In-Reply-To: <465047.patch.0d67e240a02a@nixpkgs.nixlore.dev>
References: <465047@nixpkgs.nixlore.dev> <465047.patch.0d67e240a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047#discussion_r2586928113
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -1,81 +1,233 @@
> [...]
> -                          --boost-lib-dir=${boost}/lib \
> -                          --no-use-shipped-boost \
> -                          --boost-python-libname=boost_python${major python.version}${minor python.version} \
> -                          --cuda-root=${cudatoolkit}
> -  '';
> +  build-system = [
> +    setuptools
> +    wheel

You should be able to get rid of `wheel`.
