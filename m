From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ale-py: add missing nvcc to fix CUDA build
Date: Mon, 06 Jul 2026 16:05:25 +0000
Message-ID: <538995.rc3530321575@nixpkgs.nixlore.dev>
In-Reply-To: <538995.rc3530312610@nixpkgs.nixlore.dev>
References: <538995@nixpkgs.nixlore.dev> <538995.rc3530312610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538995#discussion_r3530321575
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
> @@ -39,6 +43,14 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
> +  # disable lto on darwin, cmake cannot find llvm-ar
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace src/ale/CMakeLists.txt \
> +      --replace-fail \
> +        'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)' \
> +        'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
> +  '';

`postPatch` is expected to be right after `src`. I can move it to a separate commit if you prefer.
