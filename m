From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaxtyping: 0.3.4 -> 0.3.5
Date: Tue, 06 Jan 2026 22:12:19 +0000
Message-ID: <477110.c3716554331@nixpkgs.nixlore.dev>
In-Reply-To: <477110@nixpkgs.nixlore.dev>
References: <477110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477110#issuecomment-3716554331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait wait:
> 
> ```
> nix-repl> python3Packages.jaxtyping.tests.check
> error:
>        … while evaluating the attribute 'jaxtyping.tests.check'
>          at /home/nickcao/Projects/nixpkgs/pkgs/development/python-modules/jaxtyping/default.nix:58:5:
>            57|   passthru.tests = {
>            58|     check = finalAttrs.finalPackage.overridePythonAttrs {
>              |     ^
>            59|       # We disable tests because they complain about the version of typeguard being too new.
> 
>        … while evaluating the attribute 'finalPackage.overridePythonAttrs'
>          at /home/nickcao/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:84:40:
>            83|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
>            84|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
>              |                                        ^
>            85|       #              ^^^^
> 
>        error: attribute 'overridePythonAttrs' missing
>        at /home/nickcao/Projects/nixpkgs/pkgs/development/python-modules/jaxtyping/default.nix:58:13:
>            57|   passthru.tests = {
>            58|     check = finalAttrs.finalPackage.overridePythonAttrs {
>              |             ^
>            59|       # We disable tests because they complain about the version of typeguard being too new.
> ```

Reverted.
