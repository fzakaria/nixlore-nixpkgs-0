From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: use toFile instead of passAsFile
Date: Wed, 25 Mar 2026 21:28:07 +0000
Message-ID: <502719.c4129896631@nixpkgs.nixlore.dev>
In-Reply-To: <502719@nixpkgs.nixlore.dev>
References: <502719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502719#issuecomment-4129896631
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `nix-required-mounts.tests` now fails the eval in `master`:

```
$ nix-instantiate -A nix-required-mounts.tests
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nix-required-mounts-eval-nvidia-gpu-preset'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nix-required-mounts-eval-nvidia-gpu-preset'
         at pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

...

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: files created by builtins.toFile may not reference derivations, but shallow-config.json references !out!qrh6l503g0aapmk418a5346qwrpn5gnz-mesa-26.0.3.drv
```
