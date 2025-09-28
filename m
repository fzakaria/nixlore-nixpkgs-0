From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 28 Sep 2025 03:09:25 +0000
Message-ID: <433247.rc2384452735@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384431901@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384431901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2384452735
X-GitHub-Login: tnytown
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

Right, but I carry `nativeBuildInputs` into the final derivation as well:

https://github.com/NixOS/nixpkgs/pull/433247/files#diff-732c8dd2e74b27840284bc23cedaf83fe6bf51904081dd7d3561e9f41b464d97R241-R242
