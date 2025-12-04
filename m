From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 19:05:53 +0000
Message-ID: <467858.r3541600473@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#pullrequestreview-3541600473
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise lgtm

btw maybe we should mark framac as broken for darwin in the follow up pr, i got some weird error in install phase and it took longer than build phase (was already broken on current unstable)

```console
$ nom build github:nixos/nixpkgs/nixpkgs-unstable#framac
unpacking 'github:nixos/nixpkgs/ebc94f855ef25347c314258c10393a92794e7ab9' into the Git cache
this derivation will be built:
  /nix/store/fg4jandfq63q2hhpiqg3g11d1q87mran-frama-c-31.0.drv
frama-c> building '/nix/store/fg4jandfq63q2hhpiqg3g11d1q87mran-frama-c-31.0.drv'
frama-c> Running phase: unpackPhase
frama-c> unpacking source archive /nix/store/mryn80b77wn891gqdycyhrsh9rqg8z9s-frama-c-31.0-Gallium.tar.gz
frama-c> source root is frama-c-31.0-Gallium
frama-c> setting SOURCE_DATE_EPOCH to timestamp 1750723200 of file "frama-c-31.0-Gallium/tools/ptests/wtests.ml"
frama-c> Running phase: patchPhase
frama-c> Running phase: updateAutotoolsGnuConfigScriptsPhase
frama-c> Running phase: configurePhase
frama-c> no configure script, doing nothing
frama-c> patching script interpreter paths in ivette/api.sh
frama-c> ivette/api.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash"
frama-c> Running phase: buildPhase
frama-c> Warning: Cache directories could not be created: Read-only file system;
frama-c> disabling cache
frama-c> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
frama-c> created
frama-c> (cd _build/default/src/plugins/e-acsl/contrib/libdlmalloc && /nix/store/himpsafkr92afwx35m02cfqqkayjp7ab-gnumake-4.4.1/bin/make)
frama-c> CC           dlmalloc.c
frama-c> AR           libeacsl-dlmalloc.a
frama-c> RANLIB       libeacsl-dlmalloc.a
frama-c> buildPhase completed in 1 minutes 10 seconds
frama-c> Running phase: glibPreInstallPhase
frama-c> Running phase: glibPreInstallPhase
frama-c> Running phase: glibPreInstallPhase
frama-c> Running phase: installPhase
frama-c> install flags: SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/qk1h45cbj0mhsh3fhmnsq146cs2q3x18-frama-c-31.0/share/gsettings-schemas/frama-c-31.0/glib-2.0/schemas/ gsettingsschemadir=/nix/store/qk1h45cbj0mhsh3fhmnsq146cs2q3x18-frama-c-31.0/share/gsettings-schemas/frama-c-31.0/glib-2.0/schemas/ gsettingsschemadir=/nix/store/qk1h45cbj0mhsh3fhmnsq146cs2q3x18-frama-c-31.0/share/gsettings-schemas/frama-c-31.0/glib-2.0/schemas/ PREFIX=\$\(out\) install
frama-c> Warning: Cache directories could not be created: Read-only file system;
frama-c> disabling cache
frama-c> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
frama-c> created
frama-c> Installing Frama-C to /nix/store/qk1h45cbj0mhsh3fhmnsq146cs2q3x18-frama-c-31.0
frama-c>  Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1
```
