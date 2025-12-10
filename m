From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: init at 0.1
Date: Wed, 10 Dec 2025 19:35:30 +0000
Message-ID: <469669.rc2607973005@nixpkgs.nixlore.dev>
In-Reply-To: <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
References: <469669@nixpkgs.nixlore.dev> <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469669#discussion_r2607973005
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libGL
> +    libGLU
> +    freeglut
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];

this doesn't fix compilation with Clang[^1] (due to absence of gcc and g++, which are set by default), so let's make use of envvars
```suggestion
  preBuild = ''
    makeFlagsArray+=(
      "PREFIX=$out"
      "CC=$CC"
      "CXX=$CXX"
    )
  '';
```
[^1]: `nix-build -E 'with import path/to/nixpkgs {}; fsnav.override {stdenv=clangStdenv;}'`
