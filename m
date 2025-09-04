From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 10:25:43 +0000
Message-ID: <439791.c3252983461@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3252983461
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried a `nix-shell` command and found 2 issues:

* The Nixpkgs machinery is using `COQPATH` in this case, when it should use `ROCQPATH` (a warning)
* I get the same problem I've been seeing with `Findlib error: coq-bignums.plugin not found`.

This seems like an actual problem with `coqPackages` 9.0 and above in Nixpkgs. What do you think @proux01?
```
> nix-shell -p coq_9_0 coqPackages_9_0.bignums                                                                                                                                                                                                               1 ↵

[nix-shell:~/tools/nixpkgs]$ coqtop
Warning, feedback message received but no listener to handle it!
Welcome to Rocq 9.0.0
Warning: Deprecated environment variable COQPATH, use ROCQPATH instead.
[deprecated-coq-env-var,deprecated-since-9.0,deprecated,default]
Rocq < Require Import Bignums.BigN.BigN.
[Loading ML file rocq-runtime.plugins.ring ... done]
[Loading ML file rocq-runtime.plugins.zify ... done]
[Loading ML file rocq-runtime.plugins.micromega_core ... done]
[Loading ML file rocq-runtime.plugins.micromega ... done]
[Loading ML file rocq-runtime.plugins.btauto ... done]
[Loading ML file coq-bignums.plugin ... failed]
Toplevel input, characters 0-33:
> Require Import Bignums.BigN.BigN.
> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error:
Findlib error: coq-bignums.plugin not found in:
/nix/store/6kgrx4jf5v02nimblj7v93h2zjsr0mm7-rocq-9.0.0/lib/coq/../rocq-runtime/..
/nix/store/4692qc6ajb1v3d0vqiflip5yxl8f594c-ocaml4.14.2-findlib-1.9.8/lib/ocaml/4.14.2/site-lib


Rocq < 
```
