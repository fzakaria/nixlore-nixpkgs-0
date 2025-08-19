From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lm-eval: 0.4.8 -> 0.4.9.1; python3Packages.mlx-lm: 0.26.0 -> 0.26.3
Date: Tue, 19 Aug 2025 12:36:39 +0000
Message-ID: <434724.c3200585680@nixpkgs.nixlore.dev>
In-Reply-To: <434724@nixpkgs.nixlore.dev>
References: <434724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434724#issuecomment-3200585680
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about the previous pr!
>
> I am encountering a issue building a python3.13 env:
>
> ```shell
> nix-build -E '
>   { pythonVersion, pythonPackages, remote }:
>   let
>     parts = builtins.split ":" remote;
>     owner = builtins.elemAt parts 0;
>     branch = builtins.elemAt parts 2;
>     pkgs = import (fetchTarball {
>       url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
>     }) {};
>     python = pkgs."python${pythonVersion}";
>   in
>     python.withPackages (p: builtins.map (name: p.${name}) pythonPackages)
> '   --argstr pythonVersion "313" --argstr remote "GaetanLepage:update/python3Packages.mlx" --arg pythonPackages '["lm-eval" "mlx-lm"]'
> ```
>
> ```
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        … while evaluating derivation 'python3-3.13.5-env'
>          whose name attribute is located at /nix/store/i6823pxmgi4q055zpz5swmckrd96nbc8-source/pkgs/stdenv/generic/make-derivation.nix:480:13
> 
>        … while evaluating attribute 'passAsFile' of derivation 'python3-3.13.5-env'
>          at /nix/store/i6823pxmgi4q055zpz5swmckrd96nbc8-source/pkgs/build-support/trivial-builders/default.nix:81:9:
>            80|         inherit buildCommand name;
>            81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
>              |         ^
>            82|       }
> 
>        … while calculating requiredPythonModules for python3.13-lm-eval-0.4.9.1:
> 
>        … while calculating requiredPythonModules for python3.13-word2number-1.1:
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: future-1.0.0 not supported for interpreter python3.13
> ```
Now this succeeds (on `aarch64-darwin`) after rebasing this branch on `master`.
This PR should now be ready.
