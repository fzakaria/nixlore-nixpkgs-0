From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.anyio (with gccarch-znver4)
Date: Fri, 03 Oct 2025 02:34:59 +0000
Message-ID: <448125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448125
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05

### Steps to reproduce
```nix
  nix.settings.system-features = [
    "nixos-test"
    "benchmark"
    "big-parallel"
    "kvm"
    "gccarch-znver4"
  ];
  nixpkgs.hostPlatform = {
    # The system will take many hours and run out of space to rebuild with native support
    gcc.arch = "znver4";
    gcc.tune = "znver4";
    system = "x86_64-linux";
  };
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
pytest flags: -m pytest --ignore-glob=tests/test_sockets.py -k not\ \(test_py39_arguments\)\ and\ not\ \(test_nonexistent_main_module\)\ and\ not\ \(test_keyboardinterrupt_during_test\) -W ignore::trio.TrioDeprecationWarning -m not\ ne>
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.9.0, hypothesis-6.130.12, mock-3.14.0, xdist-3.6.1
^Mcreated: 16/16 workers^Minitialized: 1/16 workers^Minitialized: 2/16 workers^Minitialized: 3/16 workers^Minitialized: 4/16 workers^Minitialized: 5/16 workers^Minitialized: 6/16 workers^Minitialized: 7/16 workers^Minitialized: 8/16 wo>
.s...............................................................s...... [  4%]
........................................................................ [  8%]
....................................s................................... [ 13%]
........................................s......s.......s............ss.. [ 17%]
...........s..........s.........s.......s...................ss.s....sss. [ 21%]
.s................................................................s..... [ 26%]
........................................................................ [ 30%]
.................x...................................................... [ 34%]
.......................sss..s....sss..s..ss..........ss..s.............. [ 39%]
...........................................x............................ [ 43%]
......x................................................................. [ 47%]
........................................................................ [ 52%]
........................................................................ [ 56%]
........................................................................ [ 60%]
........................................................................ [ 65%]
........................................................................ [ 69%]
........................................xx.............................. [ 73%]
........................................................................ [ 78%]
.......x..................s.....s....ss............................x.... [ 82%]
....................................................................x... [ 86%]
.................................................................s.s.sss [ 91%]
.ss.s.s................s..ss............................................ [ 95%]
.................................................F...................... [ 99%]
..                                                                       [100%]
=================================== FAILURES ===================================
____________ TestBlockingPortalProvider.test_multiple_threads[trio] ____________
[gw13] linux -- Python 3.12.11 /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12
tests/test_to_thread.py:364: in test_multiple_threads
    assert len(threads) == 1
E   assert 2 == 1
E    +  where 2 = len({<Thread(Thread-24 (run_blocking_portal), stopped daemon 140737187825344)>, <Thread(Thread-25 (run_blocking_portal), stopped daemon 140737196218048)>})
=========================== short test summary info ============================
SKIPPED [1] tests/test_fileio.py:204: Path.from_uri() is only available on Python 3.13+
SKIPPED [1] tests/test_fileio.py:150: Drive only makes sense on Windows
SKIPPED [1] tests/test_fileio.py:192: Only makes sense on Windows
SKIPPED [4] tests/test_fileio.py:259: Could not find a suitable block device
SKIPPED [4] tests/streams/test_tls.py:398: could not import 'truststore': No module named 'truststore'
SKIPPED [1] tests/test_debugging.py:105: Generator based coroutines have been removed in Python 3.11
SKIPPED [4] tests/test_fileio.py:354: Path.copy() is only available on Python 3.14+
SKIPPED [4] tests/test_fileio.py:366: Path.copy() is only available on Python 3.14+
SKIPPED [1] tests/test_fileio.py:420: Path.full_match() is only available on Python 3.13+
SKIPPED [4] tests/test_fileio.py:331: Path.copy() is only available on Python 3.14+
SKIPPED [4] tests/test_fileio.py:342: Path.copy() is only available on Python 3.14+
SKIPPED [4] tests/test_fileio.py:452: os.lchmod() is not available
SKIPPED [1] tests/test_taskgroups.py:1136: Generator based coroutines have been removed in Python 3.11
SKIPPED [3] tests/test_taskgroups.py:1157: Generator based coroutines have been removed in Python 3.11
SKIPPED [4] tests/test_to_interpreter.py:28: requires Python 3.13+
SKIPPED [4] tests/test_to_interpreter.py:43: requires Python 3.13+
SKIPPED [4] tests/test_to_interpreter.py:49: requires Python 3.13+
FAILED tests/test_to_thread.py::TestBlockingPortalProvider::test_multiple_threads[trio] - assert 2 == 1
 +  where 2 = len({<Thread(Thread-24 (run_blocking_portal), stopped daemon 140737187825344)>, <Thread(Thread-25 (run_blocking_portal), stopped daemon 140737196218048)>})
====== 1 failed, 1600 passed, 49 skipped, 8 xfailed in 109.31s (0:01:49) =======
```
### Additional context

mtune march entire system rebuild

### System metadata
```
these 4 paths will be fetched (0.39 MiB download, 8.48 MiB unpacked):
  /nix/store/xlmpcglsq8l09qh03rf0virz0331pjdc-file-5.45
  /nix/store/khmqxw6b9q7rgkv6hf3gcqf2igk03z1g-gnu-config-2024-01-01
  /nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux
  /nix/store/gi6g289i9ydm3z896x67q210y0qq29zg-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/khmqxw6b9q7rgkv6hf3gcqf2igk03z1g-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/xlmpcglsq8l09qh03rf0virz0331pjdc-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/gi6g289i9ydm3z896x67q210y0qq29zg-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`
```
### Notify maintainers

@mweinelt @natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448125
