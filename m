From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.8.1 -> 1.9.0
Date: Sat, 06 Sep 2025 02:59:57 +0000
Message-ID: <440353.rc2326397737@nixpkgs.nixlore.dev>
In-Reply-To: <440353.rc2325453605@nixpkgs.nixlore.dev>
References: <440353@nixpkgs.nixlore.dev> <440353.rc2325453605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440353#discussion_r2326397737
X-GitHub-Login: yzx9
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

These issues (NVIDIA/warp#356) have been closed and are included in [milestone 1.9.0](https://github.com/NVIDIA/warp/milestone/7). I haven’t tested them on `aarch64-linux` since I’m only emulating this architecture and cannot reproduce the problems, but all tests pass on `aarch64-darwin`.

From the changelog:

> - Arguments for CPU kernels are now passed as a pointer to a structure to avoid a bug in the ARM64 calling convention implementation of the libffi library ([GH-356](https://github.com/NVIDIA/warp/issues/356)).
