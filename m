From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Wed, 18 Feb 2026 19:17:35 +0000
Message-ID: <463361.rc2824020839@nixpkgs.nixlore.dev>
In-Reply-To: <463361.rc2736522896@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev> <463361.rc2736522896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#discussion_r2824020839
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -566,7 +566,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>              # We wouldn't need to *copy* all, but it's easier and the result is temporary anyway.
>              installPhase = ''
>                mkdir -p "$out"/bin
> -              cp -a '${prevStage.bintools.bintools}'/bin/* "$out"/bin/
> +              cp -a '${prevStage.binutils.bintools}'/bin/* "$out"/bin/

Ok, if I revert the change, I get this:
```
error:
       … while evaluating a branch condition
         at /home/ross/nixpkgs/pkgs/stdenv/booter.nix:107:9:
          106|       thisStage =
          107|         if args.__raw or false then
             |         ^
          108|           args'

       … in the right operand of the update (//) operator
         at /home/ross/nixpkgs/pkgs/stdenv/booter.nix:90:44:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                            ^
           91|   ) (lib.lists.reverseList stageFuns);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: assertion '((! nativeTools) -> (((bintools != null) && (coreutils != null)) && (gnugrep != null)))' failed
       at /home/ross/nixpkgs/pkgs/build-support/bintools-wrapper/default.nix:65:1:
           64| assert nativeTools -> !propagateDoc && nativePrefix != "";
           65| assert !nativeTools -> bintools != null && coreutils != null && gnugrep != null;
             | ^
           66| assert !(nativeLibc && noLibc);
```
I'm not sure how the error happens but using `binutils` over `bintools` fixes the problem.
