From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.9 -> 7.10
Date: Sat, 06 Dec 2025 17:49:18 +0000
Message-ID: <468110.rc2595199586@nixpkgs.nixlore.dev>
In-Reply-To: <468110.patch.12140ab330d1@nixpkgs.nixlore.dev>
References: <468110@nixpkgs.nixlore.dev> <468110.patch.12140ab330d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468110#discussion_r2595199586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -60,27 +61,17 @@ stdenv.mkDerivation rec {
> [...]
> -    "F77=mpif77"
> -  ];
> +  cmakeFlags =
> +    [ ]
> +    ++ lib.optionals withMPI [
> +      "-DCMAKE_C_COMPILER=mpicc"
> +      "-DCMAKE_CXX_COMPILER=mpicxx"
> +    ];

```suggestion
  cmakeFlags = lib.optionals withMPI [
    "-DCMAKE_C_COMPILER=mpicc"
    "-DCMAKE_CXX_COMPILER=mpicxx"
  ];
```
