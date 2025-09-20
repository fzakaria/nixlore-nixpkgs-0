From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frugally-deep: revert bump&backport CMake 4 compat, rocmPackages.miopen: add regression test
Date: Sat, 20 Sep 2025 14:26:15 +0000
Message-ID: <444645.rc2365647452@nixpkgs.nixlore.dev>
In-Reply-To: <444645.rc2365646491@nixpkgs.nixlore.dev>
References: <444645@nixpkgs.nixlore.dev> <444645.rc2365646491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444645#discussion_r2365647452
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/miopen/test-frugally-deep-model-loading.nix b/pkgs/development/rocm-modules/6/miopen/test-frugally-deep-model-loading.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    $CXX -std=c++20 \
> +        -I${lib.getDev eigen}/include/eigen3 \
> +        -I${lib.getDev functionalplus}/include \
> +        -I${lib.getDev frugally-deep}/include \
> +        -I${lib.getDev nlohmann_json}/include \
> +        ${./test-frugally-deep-model-loading.cpp} \
> +        -o test_models

ROCm lack of wrapper jank
