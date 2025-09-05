From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.8.1 -> 1.9.0
Date: Fri, 05 Sep 2025 15:49:45 +0000
Message-ID: <440353.rc2325453605@nixpkgs.nixlore.dev>
In-Reply-To: <440353.patch.1641680412b7@nixpkgs.nixlore.dev>
References: <440353@nixpkgs.nixlore.dev> <440353.patch.1641680412b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440353#discussion_r2325453605
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -351,12 +342,6 @@ buildPythonPackage {
> [...]
>                ];
>                requiredSystemFeatures = lib.optionals cudaSupport [ "cuda" ];
> -              # Many unit tests fail with segfaults on aarch64-linux, especially in the sim
> -              # and grad modules. However, other functionality generally works, so we don't
> -              # mark the package as broken.
> -              #
> -              # See: https://www.github.com/NVIDIA/warp/issues/{356,372,552}
> -              meta.broken = effectiveStdenv.hostPlatform.isAarch64 && effectiveStdenv.hostPlatform.isLinux;

Is this no longer the case in `1.9`? Or have the been removed?
