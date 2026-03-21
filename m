From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/initrd: refactor `secrets` option into `secretPaths` and `extraSecretsHook`
Date: Sat, 21 Mar 2026 15:34:25 +0000
Message-ID: <493445.c4103576726@nixpkgs.nixlore.dev>
In-Reply-To: <493445@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445#issuecomment-4103576726
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We maintain backwards compatibility with pre-existing configs

That does not appear to be true. I'm using the `boot.initrd.network.ssh.hostKeys` option with pre-generated host keys for initrd ssh accessible only on the target host, but now the build host is trying to access those secrets too, and failing:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-m0-26.05.git.2cd3cac16691'
         whose name attribute is located at /home/ivan/nixops/aij/unstable/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-m0-26.05.git.2cd3cac16691'
         at /home/ivan/nixops/aij/unstable/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `system.systemBuilderCommands':

       … while evaluating definitions from `/home/ivan/nixops/aij/unstable/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `boot.initrd.secretPaths."/etc/ssh/sh_host_ed25519_key".generateSecretCommand':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: getting status of '/root/secrets': Permission denied
```
Here's my config for one affected host in case it helps: https://github.com/aij/aij-nixos-config/blob/c4e3343c5c1bb3043492ba0a7ce90057a9987e15/machines/m0/default.nix
and the relevant include: https://github.com/aij/aij-nixos-config/blob/c4e3343c5c1bb3043492ba0a7ce90057a9987e15/server.nix#L19
