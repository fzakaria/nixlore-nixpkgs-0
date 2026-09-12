From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Sat, 12 Sep 2026 23:08:22 +0000
Message-ID: <543477.c5649302260@nixpkgs.nixlore.dev>
In-Reply-To: <543477@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#issuecomment-5649302260
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updateScript doesn't eval.

```
$ nix-shell maintainers/scripts/update.nix --argstr package far2l
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:308:3:
          307|   '';
          308|   shellHook = ''
             |   ^
          309|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found a string: "--version=branch=master"
```

https://github.com/NixOS/nixpkgs/pull/562713
