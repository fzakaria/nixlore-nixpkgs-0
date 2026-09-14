From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Mon, 14 Sep 2026 09:25:56 +0000
Message-ID: <560600.c5661844506@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#issuecomment-5661844506
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this causes an evaluation error in hydra:

```
in job ‘nixos.incusVirtualMachineImage.aarch64-linux’:
error:
       … while evaluating a branch condition
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/release-combined.nix:28:5:
           27|     set:
           28|     if builtins.isAttrs set then
             |     ^
           29|       if (set.type or "") == "derivation" then

       … while calling the 'isAttrs' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/release-combined.nix:28:8:
           27|     set:
           28|     if builtins.isAttrs set then
             |        ^
           29|       if (set.type or "") == "derivation" then

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/virtualisation/incus-virtual-machine.nix':

       … while evaluating the option `image.repart.image':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `image.repart.image' was accessed but has no value defined. Try setting the option.

in job ‘nixos.incusVirtualMachineImage.x86_64-linux’:
error:
       … while evaluating a branch condition
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/release-combined.nix:28:5:
           27|     set:
           28|     if builtins.isAttrs set then
             |     ^
           29|       if (set.type or "") == "derivation" then

       … while calling the 'isAttrs' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/release-combined.nix:28:8:
           27|     set:
           28|     if builtins.isAttrs set then
             |        ^
           29|       if (set.type or "") == "derivation" then

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/virtualisation/incus-virtual-machine.nix':

       … while evaluating the option `image.repart.image':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `image.repart.image' was accessed but has no value defined. Try setting the option.
```

https://hydra.nixos.org/eval/1829120?compare=-604800&full=0#tabs-errors
