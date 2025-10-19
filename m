From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Sun, 19 Oct 2025 23:21:55 +0000
Message-ID: <448069.c3420048776@nixpkgs.nixlore.dev>
In-Reply-To: <448069@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#issuecomment-3420048776
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this broke passthru.tests for the kernels:
```
$ nix-build -A linuxKernel.kernels.linux_6_12.tests.testsForKernel
evaluation warning: override is stubbed for NixOS kernel tests, not applying changes these arguments: features kernelPatches randstructSeed
error:
       … while evaluating the attribute 'drvPath'
         at /home/zowoq/nixpkgs/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.machine.system.systemBuilderCommands':

       … while evaluating definitions from `/home/zowoq/nixpkgs/nixos/modules/system/boot/kernel.nix':

       … while evaluating definitions from `/home/zowoq/nixpkgs/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `nodes.machine.boot.extraModulePackages':

       … while evaluating definitions from `makeTest parameters':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'hello-world' missing
       at /home/zowoq/nixpkgs/nixos/tests/kernel-generic/default.nix:60:42:
           59|
           60|             boot.extraModulePackages = [ config.boot.kernelPackages.hello-world ];
             |                                          ^
           61|
```
