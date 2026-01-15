From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: 0.11.0 -> 0.12.0
Date: Thu, 15 Jan 2026 10:42:40 +0000
Message-ID: <479427.rc2693873809@nixpkgs.nixlore.dev>
In-Reply-To: <479427.rc2693376676@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev> <479427.rc2693376676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427#discussion_r2693873809
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -56,72 +58,60 @@
> [...]
> -        --replace-fail \
> -        '"-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include"' \
> -        '"-I${lib.getDev cudaPackages.cuda_cudart}/include/"'
> -    ''
> -    + lib.optionalString rocmSupport ''
> -      substituteInPlace tinygrad/runtime/autogen/hip.py \
> -        --replace-fail "/opt/rocm/" "${rocmPackages.clr}/"
> +        # Use the unwrapped variant to enable the "native" features currently unavailable in the sandbox

will `-march=native` make this non runnable on CPU's below whatever hyndra nodes use ?
