From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: 3.3.0 -> 3.3.1
Date: Tue, 03 Nov 2026 13:04:30 +0000
Message-ID: <581967.c6604560993@nixpkgs.nixlore.dev>
In-Reply-To: <581967@nixpkgs.nixlore.dev>
References: <581967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581967#issuecomment-6604560993
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `python3Packages.cython` now fails to build in `staging` as:

```
$ nix build github:NixOS/nixpkgs/staging#python3Packages.cython
error: Cannot build '/nix/store/hp20i6ij0nc3ncq6xlq692hrb61s5b2a-python3.14-cython-3.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/s6h7zw225lg5n0kjmsiyr2aq45q34alb-python3.14-cython-3.3.1-dist
         /nix/store/sliy92g25kak99pnn5fyizm1ybn0swdj-python3.14-cython-3.3.1
       Last 25 log lines:
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sf049v2zpmk99j9mac2vsbaxlg6395nw-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
       > Running phase: patchPhase
       > applying patch /nix/store/sh6hazmd50nqccjqjv5h551f0zn744hv-7970.patch
       > patching file Cython/Compiler/ExprNodes.py
       > Hunk #1 succeeded at 2378 with fuzz 2 (offset 1 line).
       > patching file tests/run/pure_pxd.srctree
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 3 out of 3 hunks ignored -- saving rejects to file tests/run/pure_pxd.srctree.rej
       For full logs, run:
         nix log /nix/store/hp20i6ij0nc3ncq6xlq692hrb61s5b2a-python3.14-cython-3.3.1.drv
```
