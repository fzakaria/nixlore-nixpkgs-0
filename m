From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pytest-codspeed: stale hooks pin and C23 incompatibility silently omit native extension
Date: Fri, 30 Oct 2026 20:40:17 +0000
Message-ID: <581128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581128
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the problem

`python3Packages.pytest-codspeed` 5.0.3 can finish building successfully on Linux x86_64 while omitting its native `dist_instrument_hooks` extension. The extension is optional in upstream `setup.py`, so the compiler errors are warnings at the package-build level. This is **not a claim that the whole package fails to build**.

I reproduced two independent compilation problems at nixpkgs `31ecbaca1bdefa45dffc409f0250bd8039ea0010`, and the same recipe is still present on [nixpkgs master (`43e02651c2eebe73662cb69cc2ecd65d7c1c44a5`)](https://github.com/NixOS/nixpkgs/blob/43e02651c2eebe73662cb69cc2ecd65d7c1c44a5/pkgs/development/python-modules/pytest-codspeed/default.nix):

1. The recipe pins `CodSpeedHQ/instrument-hooks` to `b003e5024d61cfb784d6ac6f3ffd7d61bf7b9ec9`, but the `pytest-codspeed` **v5.0.3** tag's gitlink is **`b9ddb5bc654b2e6fa13eb18efcd3a45e7ecda0bb`**. The older header lacks APIs/constants referenced by v5.0.3's `instrument_hooks_module.c`.
2. The extension build does not select a C language standard. GCC 16.2.0 defaults to GNU C23 (`__STDC_VERSION__ == 202311L`), which selects `zig_noreturn [[noreturn]]` in the generated `zig.h`. Declarations using that macro fail to parse. Upstream already fixed this second problem by adding `-std=c11`: https://github.com/CodSpeedHQ/pytest-codspeed/pull/128 (merged commit `65832cc7a7455f7c94b553bcb7f1e1a71ece1be5`). That fix is on master, not in the latest release v5.0.3.

## Reproduction

Build a Python environment with both the plugin and pytest:
```bash
nix build --impure --expr '
let
  pkgs = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/31ecbaca1bdefa45dffc409f0250bd8039ea0010.tar.gz") {};
in pkgs.python3.withPackages (ps: [ ps.pytest ps.pytest-codspeed ])
'
./result/bin/python - <<'PY'
import importlib.util
import os
import pytest_codspeed
from pytest_codspeed.instruments.hooks import InstrumentHooks

print(pytest_codspeed.__version__)
print(importlib.util.find_spec('pytest_codspeed.instruments.hooks.dist_instrument_hooks'))
os.environ['CODSPEED_ENV'] = '1'
InstrumentHooks()
PY
```
Observed:
```text
5.0.3
None
RuntimeError: Failed to load instrument hooks library: cannot import name 'dist_instrument_hooks' from 'pytest_codspeed.instruments.hooks'
```
Setting `CODSPEED_ENV` here only reaches the missing-module check; it does not establish an end-to-end CodSpeed benchmark environment. Normal operation outside a CodSpeed environment intentionally permits a no-measurement fallback.

## Compiler isolation and controls

Compiling the actual generated `dist/core.c` from the recipe's pinned `instrument-hooks` source with GCC 16.2.0:
```text
default GNU C23: fails
core.c:778:30: error: expected identifier or '(' before 'void'
  static zig_cold zig_noreturn void bincode_invalidProtocol__anon_2430__4213(void);

-std=c11: succeeds
-std=gnu17: succeeds
```
A standalone reduction of that syntax problem:
```c
#define zig_cold __attribute__((cold))
#if __STDC_VERSION__ >= 202311L
#define zig_noreturn [[noreturn]]
#else
#define zig_noreturn _Noreturn
#endif
static zig_cold zig_noreturn void panic(void) { __builtin_trap(); }
```
```bash
gcc -std=gnu23 -c minimal.c  # fails as above
gcc -std=c11 -c minimal.c    # succeeds
```
However, **C11 alone is insufficient for this nixpkgs recipe**. Compiling the v5.0.3 wrapper against the recipe's `b003e502.../includes` then fails with undeclared functions such as `instrument_hooks_current_timestamp`, `instrument_hooks_add_marker`, and `instrument_hooks_set_environment`, plus undeclared `MARKER_TYPE_*` and `FEATURE_DISABLE_CALLGRIND_MARKERS` constants.

Positive control: using the tag's matching `b9ddb5bc...` source **and** `-std=c11`, the actual generated core and Python wrapper compile and link (manual compiler probe, not a rebuilt fixed Nix derivation), the resulting extension imports, and its public `instrument_hooks_current_timestamp()` returns a positive timestamp. This verifies the compilation/import path, not an end-to-end performance measurement.

## Expected behavior

On an upstream-supported Linux x86_64 platform, building from source should produce the native instrumentation extension, rather than silently ship a plugin unable to initialize its hooks in a CodSpeed environment.

The recipe should use a matching instrument-hooks source and include the upstream C11 build correction (or another verified equivalent). Keeping the native extension optional may still be appropriate on unsupported platforms; the issue here is the two reproducible compiler failures on a supported platform.

Environment: x86_64-linux, GCC 16.2.0, CPython 3.14.8, pytest-codspeed 5.0.3. Current instrument-hooks CI explicitly compiles its GCC/Clang matrices using `-std=c11`; I am not asserting upstream promises GCC 16/C23 compatibility.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581128
