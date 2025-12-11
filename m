From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 11 Dec 2025 15:48:11 +0000
Message-ID: <446307.c3642555837@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3642555837
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 rebasing to master should fix the issue.

I was able to reproduce this issue on `e7ab48b0bc834494033b36e671b095ae7e039060` (the last nixpkgs commit on this pr's branch)
```
HEAD is now at e7ab48b0bc83 python3Packages.baize: 0.22.2 -> 0.23.1 (#445851)
➜ nixpkgs (e7ab48b0bc83) ✔ nix fmt
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'treefmt'
         whose name attribute is located at /nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'text' of derivation 'treefmt'
         at /nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source/pkgs/build-support/trivial-builders/default.nix:129:13:
          128|           inherit
          129|             text
             |             ^
          130|             executable

       … while evaluating the option `build.configFile':

       … while evaluating the option `settings.formatter.biome.options':

       … while evaluating definitions from `/nix/store/cahbgx59xna1qkacd5i63zkwg1jyvqkg-source/programs/biome.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
         specified: sha256:07qlk53lja9rsa46b8nv3hqgdzc9mif5r1nwh7i8mrxcqmfp99s2
         got:       sha256:1d909q6abxc3kcaqx4b9ibkfgzpwds5l8cylans8gpz0kvl3b1lz
➜ nixpkgs (e7ab48b0bc83) ✔
```
`nix fmt` is working fine on master
