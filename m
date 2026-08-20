From: "Suhail-TII" <Suhail-TII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 20 Aug 2026 18:21:23 +0000
Message-ID: <487341.c5359977792@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-5359977792
X-GitHub-Login: Suhail-TII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Independent corroboration from a downstream: we hit this same set at `nixos-26.05` — the missing `setuptools-rust`, the 9.2.193-against-9.2.154 split, and `cle` needing `pyxdia` + `uefi-firmware` — and worked around it out-of-tree. The approach here matches what we ended up with, so this has my vote.

One data point that may help pin down the target version. The pycparser-2.x monkeypatch in `angr/sim_type.py` (`self.clex.filename = ...`) survives to **9.2.194** and is gone in **9.2.195**:

| angr | `sim_type.py` monkeypatch | declares |
|---|---|---|
| 9.2.192 – 9.2.193 | present | `pycparser>=2.18` |
| 9.2.194 | present | `pycparser>=2.18,<3.0` |
| 9.2.195+ | gone | `pycparser~=3.0` |

nixpkgs ships pycparser 3.00, so anything below 9.2.195 dies at `import angr` with `AttributeError: property 'filename' of 'CLexer' object has no setter`. The 9.2.197 targeted here is on the right side of that line; #482447 (→ 9.2.194) would not be, and would need a pycparser < 3 pin to import at all.

One thing that may be missing here: upstream's pyvex `CMakeLists` lacks a dependency edge between the custom command that populates `pyvex/include/*.h` and the vex objects that include them, so a parallel `ninja` run can compile against half-written headers — `libvex_ir.h:822: error: unterminated comment`, around step 7/61. @brianmcgillion diagnosed this and documented it in [`re-benchmark/nix/overlay.nix#L181-L187`](https://github.com/brianmcgillion/re-benchmark/blob/35726d244274b410f3a768db8023b315b56c833a/nix/overlay.nix#L181-L187), working around it with:
```nix
env.CMAKE_BUILD_PARALLEL_LEVEL = "1";
enableParallelBuilding = false;
```
I have not reproduced it against this branch, so treat it as a flag rather than a finding — but it is a race, which means it would pass CI and then fail intermittently for users.

The only thing actually blocking this looks like the merge conflict. Happy to build and report on aarch64-linux once it rebases, if that helps.
