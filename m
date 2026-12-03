From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msp430Newlib: fix unresolved infinite-recursion for cross-compilation pkgsCross
Date: Thu, 03 Dec 2026 02:18:21 +0000
Message-ID: <596889.c7365315917@nixpkgs.nixlore.dev>
In-Reply-To: <596889@nixpkgs.nixlore.dev>
References: <596889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596889#issuecomment-7365315917
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs before: 
```
nix-repl> pkgsCross.msp430.hello
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'hello-msp430-elf-2.12.3'
         whose name attribute is located at /nix/store/1rqijhvidg49n2bzf7dpgqa22wh5spzg-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'stdenv' of derivation 'hello-msp430-elf-2.12.3'
         at /nix/store/1rqijhvidg49n2bzf7dpgqa22wh5spzg-source/pkgs/stdenv/generic/make-derivation.nix:704:19:
          703|             );
          704|           inherit stdenv;
             |                   ^
          705|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at «nix-internal»/derivation-internal.nix:50:7:
           49|     value = commonAttrs // {
           50|       outPath = strict.${outputName};
             |       ^
           51|       drvPath = strict.drvPath;

nix-repl> 
```

nixpkgs after fix: 
```
nix-repl> pkgsCross.msp430.hello
«derivation /nix/store/g51zijqs3p2zk7ba9m62x76h8a9ciwa6-hello-msp430-elf-2.12.3.drv»
```
