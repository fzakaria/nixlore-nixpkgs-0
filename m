From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 03:02:39 +0000
Message-ID: <451514.rc2434429098@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434429098
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    libvorbis
> +    lua
> +    smpeg
> +  ]
> +  ++ (if stdenv.isDarwin then [ freetype ] else [ fontconfig ]);
> +
> +  # The build script for BSDs also fall under Makefile.Linux
> +  makefile = if stdenv.isDarwin then "Makefile.MacOSX" else "Makefile.Linux";

We are trying to deprecate `stdenv.isFoo` since it is ambiguous in the presence of cross‐compilation, so:

```suggestion
  ++ (if stdenv.hostPlatform.isDarwin then [ freetype ] else [ fontconfig ]);

  # The build script for BSDs also fall under Makefile.Linux
  makefile = if stdenv.hostPlatform.isDarwin then "Makefile.MacOSX" else "Makefile.Linux";
```
