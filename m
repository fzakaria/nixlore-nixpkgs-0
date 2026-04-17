From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Fri, 17 Apr 2026 17:02:16 +0000
Message-ID: <510611.rc3101956030@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r3101956030
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = with kdePackages; [
> +    qmake
> +    wrapQtAppsHook
> +  ];
> +  buildInputs = with kdePackages; [ qtbase ];
> +
> +  configurePhase = "qmake6 $src/src";
> +  buildPhase = "make -j$NIX_BUILD_CORES";

```suggestion
enableParallelBuilding = true;
```
i believe you can remove the explicit buildphase definition here. 
See: https://github.com/NixOS/nixpkgs/blob/bb997e6a69b0e6b7ed1e1fd774a2d55318a02b24/pkgs/stdenv/generic/setup.sh#L1506 and [enableParallelBuilding](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-enableParallelBuilding)
