From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: Disable borked test on ppc64
Date: Wed, 08 Oct 2025 20:51:08 +0000
Message-ID: <450059.rc2415007855@nixpkgs.nixlore.dev>
In-Reply-To: <450059.patch.31b743d9652d@nixpkgs.nixlore.dev>
References: <450059@nixpkgs.nixlore.dev> <450059.patch.31b743d9652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450059#discussion_r2415007855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -81,6 +82,10 @@ buildPythonPackage rec {
>      # remove needless reference to full Python path stored in built wheel
>      substituteInPlace numpy/meson.build \
>        --replace-fail 'py.full_path()' "'python'"
> +
> +    # Test_POWER_Features::test_features - FileNotFoundError: [Errno 2] No such file or directory: '/bin/true'
> +    substituteInPlace numpy/_core/tests/test_cpu_features.py \
> +      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'

Thanks!
