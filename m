From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] force-riscv: init at 0.9.0-unstable-2023-10-17
Date: Sun, 03 Aug 2025 18:59:33 +0000
Message-ID: <429179.rc2250095300@nixpkgs.nixlore.dev>
In-Reply-To: <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
References: <429179@nixpkgs.nixlore.dev> <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429179#discussion_r2250095300
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/force-riscv/package.nix b/pkgs/by-name/fo/force-riscv/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "FORCE_PYTHON_LIB=${pythonWithPybind}/lib"
> +    "FORCE_PYTHON_INC=${pythonWithPybind}/include/${pythonWithPybind.libPrefix}"
> +    "PICKY=" # Fix build failure in pybind11 due to -Weffc++
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase =

add pre and post install hooks
```nix
runHook preInstall

< content >

runHook postInstall
```
