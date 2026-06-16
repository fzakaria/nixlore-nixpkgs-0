From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Tue, 16 Jun 2026 07:41:29 +0000
Message-ID: <530162.c4716127061@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#issuecomment-4716127061
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell maintainers/scripts/coverage.nix --argstr package fava`

```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-coverage-checker'
         whose name attribute is located at /home/sigmanificient/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-coverage-checker'
         at /home/sigmanificient/repos/nixpkgs/maintainers/scripts/coverage.nix:352:3:
          351|   '';
          352|   shellHook = ''
             |   ^
          353|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'hash' missing
       at /home/sigmanificient/repos/nixpkgs/maintainers/scripts/coverage.nix:265:40:
          264|           # https://github.com/NixOS/nixpkgs/issues/325892
          265|           srihash = !(lib.hasInfix ":" package.src.hash);
             |                                        ^
          266|         };
```

:eyes:
