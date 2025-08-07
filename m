From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case, do some cleanup
Date: Thu, 07 Aug 2025 01:20:23 +0000
Message-ID: <426394.rc2258650122@nixpkgs.nixlore.dev>
In-Reply-To: <426394.rc2258636735@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev> <426394.rc2258636735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394#discussion_r2258650122
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
> @@ -10,35 +9,40 @@
> [...]
> -  propagatedBuildInputs = [ cffi ];
> +  build-system = [
> +    cffi
> +    cmake
> +    setuptools
> +  ];
> +
> +  dependencies = [ cffi ];

Yup, it is used during build-time for ffibuilder and of course also during runtime (as is usual with ffi stuff)
