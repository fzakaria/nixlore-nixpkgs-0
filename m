From: "beckend" <beckend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: subcommand eval - option impure-derivations is ignored
Date: Thu, 29 Jan 2026 15:37:51 +0000
Message-ID: <485071.c3818464279@nixpkgs.nixlore.dev>
In-Reply-To: <485071@nixpkgs.nixlore.dev>
References: <485071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485071#issuecomment-3818464279
X-GitHub-Login: beckend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also true for `nix run`
```fish
> nix run --impure --extra-experimental-features impure-derivations '.#nixosConfigurations."host_admin:x86_64-linux".config.this.monkeys.pre-evaluation.impure-local-execution'
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'impure-pre-eval-runner-c7b68ac37f364473e922936708e7f43c293dd07b295171566c07ff5fe024fab9'
         whose name attribute is located at /nix/store/a37mhq8s8yb1vnh7hy5yx6vfl9ggxdfl-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute '__impure' of derivation 'impure-pre-eval-runner-c7b68ac37f364473e922936708e7f43c293dd07b295171566c07ff5fe024fab9'
         at /nix/store/r74flk7x1b622wrjx7ajhxnqc307vw8c-source/configs/modules/base/options/monkeys/pre_evaluation.nix:57:9:
           56|         __noSysInfo = true;
           57|         __impure = true;
             |         ^
           58|

       error: experimental Nix feature 'impure-derivations' is disabled; add '--extra-experimental-features impure-derivations' to enable it
```
