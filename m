From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Wed, 23 Sep 2026 03:16:43 +0000
Message-ID: <524484.rc4078736841@nixpkgs.nixlore.dev>
In-Reply-To: <524484.rc3771530404@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.rc3771530404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4078736841
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -0,0 +1,88 @@
> [...]
> +  postInstall = ''
> +    # The Python wheel expects libmlx.dylib and mlx.metallib to live under
> +    # mlx/lib next to the extension module, but those files are shipped by the
> +    # separate mlx-metal wheel.
> +    ln -s ${mlx-metal}/${python.sitePackages}/mlx/lib $out/${python.sitePackages}/mlx/lib
> +  '';
> +
> +  pythonImportsCheck = [ "mlx" ];

Thanks for the example! Extracted shared tests in [88763a385ac7](https://github.com/NixOS/nixpkgs/commit/88763a385ac7c4c4cd2889bc544c1f397e412f98), including the matmul benchmark. The wheel tests check Metal availability and run outside the sandbox with --gpu.
