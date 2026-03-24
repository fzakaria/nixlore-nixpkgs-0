From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Tue, 24 Mar 2026 00:45:22 +0000
Message-ID: <502666.rc2978394360@nixpkgs.nixlore.dev>
In-Reply-To: <502666.rc2978231776@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.rc2978231776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978394360
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
> @@ -88,9 +88,6 @@ stdenv.mkDerivation rec {
>      ./gsutil-disable-updates.patch
>    ];
>  
> -  # Prevent Python from writing bytecode to ensure build determinism
> -  env.PYTHONDONTWRITEBYTECODE = "1";
> -

This is equivalent to setting `-B` which we set in [`CLOUDSDK_PYTHON_ARGS`](https://github.com/NixOS/nixpkgs/pull/502666/changes#diff-ffe2510d57a39bb1b1b83401822325d6db00147e3f8e13ad7df5327f395775d2R117). `*.pyc` and `__pycache__` are only created at runtime (unless using `compileall`), and we're only running the interpreter with `compileall`.

See https://docs.python.org/3/using/cmdline.html#envvar-PYTHONDONTWRITEBYTECODE
