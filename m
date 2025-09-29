From: "iljod" <iljod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.8 -> 2.4.9
Date: Mon, 29 Sep 2025 20:36:25 +0000
Message-ID: <446014.c3348959691@nixpkgs.nixlore.dev>
In-Reply-To: <446014@nixpkgs.nixlore.dev>
References: <446014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446014#issuecomment-3348959691
X-GitHub-Login: iljod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn’t build, or even evaluate.
>
> ```
> $ env NIXPKGS_ALLOW_UNFREE=1 nix build -Lf . vagrant
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        … while evaluating derivation 'vagrant-2.4.9'
>          whose name attribute is located at /home/anders/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:539:13
> 
>        … while evaluating attribute 'postInstall' of derivation 'vagrant-2.4.9'
>          at /home/anders/nixpkgs/pkgs/by-name/va/vagrant/package.nix:94:3:
>            93|   #   - qemu: Make 'qemu-img' available for 'vagrant package'
>            94|   postInstall =
>              |   ^
>            95|     let
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: assertion '((gemFiles).gemdir != null)' failed
>        at /home/anders/nixpkgs/pkgs/development/ruby-modules/bundled-common/default.nix:100:7:
>            99|     (lib.optionalString bundledByPath (
>           100|       assert gemFiles.gemdir != null;
>              |       ^
>           101|       "cp -a ${gemFiles.gemdir}/* $out/"
> ```
yea something very weird is happening, I had it build before, like with a flake pinning the top of my commit, and then building that, and that perfectly worked, and it even build, and passed all the nix tests as you can see here

And I used AI for 1 part
To figure out how to use bundix to update the gemset.nix
SO to get the correct bundix commands, and update it
But all the code worked, and then now that it is in unstable idk how it broke, I had it working before, and all the tests worked
Because most of the other code from the package.nix, came from another closed commit, and my friend asked me to try and fix it
