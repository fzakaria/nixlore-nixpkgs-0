From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Mon, 20 Jul 2026 22:37:36 +0000
Message-ID: <541797.c5027944383@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5027944383
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are down to two direct failures.

The actual error log from Equations is this one:

```
error: builder for '/nix/store/851cd82xfnh0gwmij5phryv7xcys87n5-coq9.1-equations-1.3.1+9.1.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rnbiy6db8r36q6k4ycsap9k2926kfc3d-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Permission denied; disabling
       > cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > File "theories/dune", line 8, characters 11-17:
       > 8 |  (theories Stdlib))
       >                ^^^^^^
       > Theory "Stdlib" has not been found.
       > -> required by theory Equations in theories/dune:3
       > -> required by _build/default/theories/CoreTactics.glob
       > -> required by
       >    _build/install/default/lib/coq/user-contrib/Equations/CoreTactics.glob
       > -> required by _build/default/rocq-equations.install
       > -> required by alias install
       >
       For full logs, run:
        nix log /nix/store/851cd82xfnh0gwmij5phryv7xcys87n5-coq9.1-equations-1.3.1+9.1.drv
```
