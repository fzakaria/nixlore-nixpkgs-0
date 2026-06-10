From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: cleanup
Date: Wed, 10 Jun 2026 13:22:13 +0000
Message-ID: <530108.rc3388641001@nixpkgs.nixlore.dev>
In-Reply-To: <530108.rc3387036220@nixpkgs.nixlore.dev>
References: <530108@nixpkgs.nixlore.dev> <530108.rc3387036220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530108#discussion_r3388641001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -67,7 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Although not always needed, it is needed if cmakeFlags include
>      # GPU_API=cuda, and it doesn't users that don't enable the GPU package.
>      autoAddDriverRunpath
> -  ];
> +  ]
> +  ++ lib.optionals packages.PYTHON [ python3 ];

> I discovered this by enabling `strictDeps`:
> 
> ```
> CMake Error at CMakeLists.txt:228 (message):
>   LAMMPS requires Python 3.6 or later
> ```

Cool, thanks!
