From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Fri, 25 Sep 2026 15:31:24 +0000
Message-ID: <524484.rc4106061609@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4106061609
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -0,0 +1,95 @@
> [...]
> +      "mlx-bin ${finalAttrs.version} requires mlx-metal ${finalAttrs.version}, but got ${mlx-metal.version}";
> +    [ mlx-metal ];
> +
> +  postInstall = ''
> +    # The Python wheel expects libmlx.dylib and mlx.metallib to live under
> +    # mlx/lib next to the extension module, but those files are shipped by the
> +    # separate mlx-metal wheel.
> +    ln -s ${mlx-metal}/${python.sitePackages}/mlx/lib $out/${python.sitePackages}/mlx/lib

We should also symlink `include` and `share`.
