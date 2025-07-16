From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.7.6 -> 1.7.8
Date: Wed, 16 Jul 2025 18:28:09 +0000
Message-ID: <425862.c3079804676@nixpkgs.nixlore.dev>
In-Reply-To: <425862@nixpkgs.nixlore.dev>
References: <425862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425862#issuecomment-3079804676
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test is broken on master:
```console
$ nom build --impure .#nixosTests.nvidia-container-toolkit -L
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/3ngrkr0shdjhgpzzz9yl4yf7d5q7kg2a-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.no-gpus.system.build.toplevel':

       … while evaluating definitions from `/nix/store/3ngrkr0shdjhgpzzz9yl4yf7d5q7kg2a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.no-gpus.assertions':

       … while evaluating definitions from `/nix/store/3ngrkr0shdjhgpzzz9yl4yf7d5q7kg2a-source/nixos/modules/hardware/graphics.nix':

       … while evaluating the option `nodes.no-gpus.hardware.graphics.enable':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `nodes.no-gpus.hardware.graphics.enable' has conflicting definition values:
       - In `/nix/store/3ngrkr0shdjhgpzzz9yl4yf7d5q7kg2a-source/nixos/tests/nvidia-container-toolkit.nix': false
       - In `/nix/store/3ngrkr0shdjhgpzzz9yl4yf7d5q7kg2a-source/nixos/modules/services/hardware/nvidia-container-toolkit': true
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
I'll submit a separate PR and a backport (if I remember).

EDIT: I will not have the time to figure out what changes need to be made to the modules for a while.
