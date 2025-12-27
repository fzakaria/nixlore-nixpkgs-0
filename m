From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 16:12:18 +0000
Message-ID: <474476.rc2649207368@nixpkgs.nixlore.dev>
In-Reply-To: <474476.patch.fb7301747507@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev> <474476.patch.fb7301747507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#discussion_r2649207368
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -73,12 +74,25 @@ buildPythonPackage rec {
> [...]
> +      # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
> +      # Patching of numpy.distutils is needed to prevent it from undoing the
> +      # patch to distutils.
> +      ./numpy-distutils-C++.patch
> +    ]
> +    ++
> +      lib.optionals
> +        (pythonAtLeast "3.14" && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)

I would have preferred if the patch was applied unconditionally, so that in the near future, trying to update `python3.pkgs.numpy` (which equals `python313.pkgs.numpy`), will not fail to miss the patch does not apply.
