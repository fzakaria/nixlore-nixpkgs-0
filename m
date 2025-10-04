From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.10.2 -> 0.11.0
Date: Sat, 04 Oct 2025 19:48:39 +0000
Message-ID: <448598.c3368501979@nixpkgs.nixlore.dev>
In-Reply-To: <448598@nixpkgs.nixlore.dev>
References: <448598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448598#issuecomment-3368501979
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The CPU build is failing with:
>
> ```
> /build/source/csrc/cpu/dnnl_helper.cpp:4:10: fatal error: common/memory_desc.hpp: No such file or directory
>     4 | #include "common/memory_desc.hpp"
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~
> compilation terminated.
> ```
This one of my commits?

To test yours I did
```console
nix-build \
-I nixpkgs=https://github.com/GaetanLepage/nixpkgs/archive/a9236fb9d3f2f741926c729f7d40b0c70b365767.tar.gz   \
--expr 'with import <nixpkgs> { }; python313Packages.vllm' --builders ''
```
returning:
```console
this derivation will be built:
  /nix/store/2zmf5q0il7i0qy9f565816597aa31ca8-python3.13-vllm-0.11.0.drv
building '/nix/store/2zmf5q0il7i0qy9f565816597aa31ca8-python3.13-vllm-0.11.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/hxlgqx50a56bbljnkmb2kfrkrvpylrbr-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/vllm/worker/worker_base.py"
Running phase: patchPhase
applying patch /nix/store/rgygdazkdpmg5kf5nxg3v6igra4l8wxf-0002-setup.py-nix-support-respect-cmakeFlags.patch
patching file setup.py
Hunk #1 succeeded at 20 with fuzz 2 (offset 5 lines).
Hunk #2 succeeded at 157 with fuzz 2 (offset -11 lines).
applying patch /nix/store/2rcbrlj5rhmx6kz64jj1kwpfqsi80idr-0003-propagate-pythonpath.patch
patching file vllm/model_executor/models/registry.py
Hunk #1 succeeded at 959 (offset 438 lines).
applying patch /nix/store/1z3216nq44d82r5kyxllsf3p4wv9k5jw-0005-drop-intel-reqs.patch
patching file requirements/cpu.txt
Hunk #1 FAILED at 21.
1 out of 1 hunk FAILED -- saving rejects to file requirements/cpu.txt.rej
error: Cannot build '/nix/store/2zmf5q0il7i0qy9f565816597aa31ca8-python3.13-vllm-0.11.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5g61ygbkm3qy1bzfr43bybk88gfsz0j2-python3.13-vllm-0.11.0
         /nix/store/a0s7dp7qgfvqmk71minyk1yhc5nxgrci-python3.13-vllm-0.11.0-dist
       Last 25 log lines:
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hxlgqx50a56bbljnkmb2kfrkrvpylrbr-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/vllm/worker/worker_base.py"
       > Running phase: patchPhase
       > applying patch /nix/store/rgygdazkdpmg5kf5nxg3v6igra4l8wxf-0002-setup.py-nix-support-respect-cmakeFlags.patch
       > patching file setup.py
       > Hunk #1 succeeded at 20 with fuzz 2 (offset 5 lines).
       > Hunk #2 succeeded at 157 with fuzz 2 (offset -11 lines).
       > applying patch /nix/store/2rcbrlj5rhmx6kz64jj1kwpfqsi80idr-0003-propagate-pythonpath.patch
       > patching file vllm/model_executor/models/registry.py
       > Hunk #1 succeeded at 959 (offset 438 lines).
       > applying patch /nix/store/1z3216nq44d82r5kyxllsf3p4wv9k5jw-0005-drop-intel-reqs.patch
       > patching file requirements/cpu.txt
       > Hunk #1 FAILED at 21.
       > 1 out of 1 hunk FAILED -- saving rejects to file requirements/cpu.txt.rej
       For full logs, run:
         nix log /nix/store/2zmf5q0il7i0qy9f565816597aa31ca8-python3.13-vllm-0.11.0.drv
```
(why I updated the patch in my branch).

I was getting the missing `common/memory_desc.hpp` error in earlier commits, but my latest, f171f16d13e40f686549b4f173c71fb35f2047d1 seems to build, can you check it?
