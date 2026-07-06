From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ale-py: add missing nvcc to fix CUDA build
Date: Mon, 06 Jul 2026 16:04:15 +0000
Message-ID: <538995.rc3530314234@nixpkgs.nixlore.dev>
In-Reply-To: <538995.patch.aa245ebdb4ef@nixpkgs.nixlore.dev>
References: <538995@nixpkgs.nixlore.dev> <538995.patch.aa245ebdb4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538995#discussion_r3530314234
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
> @@ -49,13 +61,10 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    substituteInPlace src/ale/CMakeLists.txt \
> -      --replace-fail \
> -        'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)' \
> -        'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
> -  '';
> +  nativeBuildInputs = lib.optionals config.cudaSupport [
> +    # Required by opencv's cmake
> +    cudaPackages.cuda_nvcc

Looks good I guess.
