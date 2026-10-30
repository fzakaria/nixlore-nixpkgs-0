From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] level-zero: add its own lib dir to RUNPATH
Date: Fri, 30 Oct 2026 00:49:07 +0000
Message-ID: <580754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580754
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loader dlopen()s its layers (ex. libze_tracing_layer.so.1), so add its own lib directory to the RUNPATH.
```python
# test.py
import ctypes, sys
ze = ctypes.CDLL(sys.argv[1] + "/lib/libze_loader.so.1")
print("zeInit:          %#x" % (ze.zeInit(0) & 0xffffffff))
print("zelTracerCreate: %#x" % (ze.zelTracerCreate((ctypes.c_void_p * 3)(1), ctypes.byref(ctypes.c_void_p())) & 0xffffffff))
```
```console
$ # Before (0x78000001 is ZE_RESULT_ERROR_UNINITIALIZED)
$ python3 test.py "$(nix-build --no-out-link -A level-zero)"
zeInit:          0x0
zelTracerCreate: 0x78000001
$ # After
$ python3 test.py "$(nix-build --no-out-link -A level-zero)"
zeInit:          0x0
zelTracerCreate: 0x0
```
AI was used to determine this issue, but the patch itself was written by yours truly

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580754
base-commit: 3c404f15212c2e1cecf2c4bf6d367bc2f0f939e2
