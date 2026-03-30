From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: fetch upstream patch to allow gcc 14 with cuda 12.9
Date: Mon, 30 Mar 2026 21:40:07 +0000
Message-ID: <504339.c4158349096@nixpkgs.nixlore.dev>
In-Reply-To: <504339@nixpkgs.nixlore.dev>
References: <504339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504339#issuecomment-4158349096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims that [1b84b0e](https://github.com/NixOS/nixpkgs/commit/1b84b0eca01ab624115a3de1a0ef1d40f3588c57) `python3Packages.torch: refactor passthru.tests` broke `python3Packages.torch-bin.tests` eval as:
> 
> ```
> $ nix-instantiate -A python3Packages.torch-bin.tests
> error:
>        … while calling the 'abort' builtin
>          at lib/customisation.nix:339:7:
>           338|     else
>           339|       abort "lib.customisation.callPackageWith: ${error}";
>              |       ^
>           340|
> 
>        error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "cudaSupport" at pkgs/development/python-modules/torch/tests/default.nix:10'
> ```

Sorry for the regression.
Should be fixed by https://github.com/NixOS/nixpkgs/pull/505112.
