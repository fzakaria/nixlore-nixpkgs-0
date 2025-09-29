From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.8 -> 2.4.9
Date: Mon, 29 Sep 2025 20:19:04 +0000
Message-ID: <446014.c3348900122@nixpkgs.nixlore.dev>
In-Reply-To: <446014@nixpkgs.nixlore.dev>
References: <446014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446014#issuecomment-3348900122
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t build, or even evaluate.
```console
$ env NIXPKGS_ALLOW_UNFREE=1 nix build -Lf . vagrant
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'vagrant-2.4.9'
         whose name attribute is located at /home/anders/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'postInstall' of derivation 'vagrant-2.4.9'
         at /home/anders/nixpkgs/pkgs/by-name/va/vagrant/package.nix:94:3:
           93|   #   - qemu: Make 'qemu-img' available for 'vagrant package'
           94|   postInstall =
             |   ^
           95|     let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: assertion '((gemFiles).gemdir != null)' failed
       at /home/anders/nixpkgs/pkgs/development/ruby-modules/bundled-common/default.nix:100:7:
           99|     (lib.optionalString bundledByPath (
          100|       assert gemFiles.gemdir != null;
             |       ^
          101|       "cp -a ${gemFiles.gemdir}/* $out/"
```
