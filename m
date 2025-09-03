From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Wed, 03 Sep 2025 23:08:44 +0000
Message-ID: <439791.c3251083128@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3251083128
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @proux01, I saw you've been working on Coq packages recently. Any chance you could take a look at this?

I was also wondering if you'd be able to tell me why version 9.0 packages don't seem to work the same way. I showed above how to run a console with packages using version 8.20. But if I try the same command using the default `coq`/`coqPackages`, which uses 9.0, there's a problem importing the package:

```
> nix run --impure --expr 'with import ./. {}; jupyter-console.withSingleKernel ((coq-kernel).definitionWithPackages (with coqPackages; [bignums stdlib]))'        
Jupyter console 6.6.3

The Rocq Prover, version 9.0.0
compiled with OCaml 4.14.2

In [1]: Require Import Bignums.BigN.BigN.
Out[1]: 
Error: Findlib error: coq-bignums.plugin not found in:
/nix/store/6kgrx4jf5v02nimblj7v93h2zjsr0mm7-rocq-9.0.0/lib/coq/../rocq-runtime/..
/nix/store/4692qc6ajb1v3d0vqiflip5yxl8f594c-ocaml4.14.2-findlib-1.9.8/lib/ocaml/4.14.2/site-lib
```
