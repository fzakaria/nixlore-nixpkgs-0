From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 14:32:05 +0000
Message-ID: <431973.c3228451799@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3228451799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now failing during compilation (`buildPhase`) with:
```
^M[2151/7093] Building CXX object c10/CMakeFiles/c10.dir/core/Device.cpp.o^M[2152/7093] Building CXX object c10/CMakeFiles/c10.dir/core/ConstantSymNodeImpl.cpp.o^M[2152/7093] Building CXX object c10/CMakeFiles/c1>
FAILED: [code=1] /build/pytorch/torch/utils/data/datapipes/datapipe.pyi
cd /build/pytorch && /nix/store/0vnarm4qjnj16dr3zj9kwq6bn79c0icn-cmake-3.31.7/bin/cmake -E env PYTHONPATH="/build/pytorch/torch/.." /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 /build>
Traceback (most recent call last):
  File "/build/pytorch/torch/utils/data/datapipes/gen_pyi.py", line 6, in <module>
    from typing_extensions import deprecated
ModuleNotFoundError: No module named 'typing_extensions'
^M[2297/7093] Building C object sleef/src/libm/CMakeFiles/sleefdetsse2.dir/sleefsimddp.c.o^M[2298/7093] Building C object sleef/src/libm/CMakeFiles/sleefsse2.dir/sleefsimddp.c.o^M[2299/7093] Regenerating version >
ninja: build stopped: subcommand failed.
```
It's weird because `typing-extensions` is in `dependencies`...

Probably introduced in https://github.com/pytorch/pytorch/commit/9b2a45ac7d2bad031e4ba0183115d4430562214d.
