From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 14:53:45 +0000
Message-ID: <433247.rc2388284900@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384431901@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384431901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2388284900
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +        ln -s build/symbols_mangled_${tag}.dat
> +      '';
> +
> +    cmakeFlags = with llvmPackages; [
> +      (lib.cmakeFeature "Python_ROOT_DIR" "${pythonBuildEnv}")
> +
> +      (lib.cmakeFeature "LLVM_DIR" "${lib.getDev libllvm}/lib/cmake/llvm")
> +      (lib.cmakeFeature "Clang_DIR" "${lib.getDev libclang}/lib/cmake/clang")

I dont know cross build. But  put llvmPackages.{libclang,llvm} in buildInputs should be suffice to help cmake find the config module.
