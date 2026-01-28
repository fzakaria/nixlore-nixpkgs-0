From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arxiv: 2.3.1 -> 2.4.0
Date: Wed, 28 Jan 2026 22:14:45 +0000
Message-ID: <482463.c3814204145@nixpkgs.nixlore.dev>
In-Reply-To: <482463@nixpkgs.nixlore.dev>
References: <482463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482463#issuecomment-3814204145
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482463](https://github.com/NixOS/nixpkgs/pull/482463)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482463`
Commit: [`2262e3878de6bbad2c416aa1c90b49e11b5c75aa`](https://github.com/NixOS/nixpkgs/commit/2262e3878de6bbad2c416aa1c90b49e11b5c75aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2262e3878de6bbad2c416aa1c90b49e11b5c75aa..pull/482463/head))
Merge: [`760468a9a7617bfcaab82dac85616616df49a9c6`](https://github.com/NixOS/nixpkgs/commit/760468a9a7617bfcaab82dac85616616df49a9c6)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21457039814

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.papis
- python314Packages.papis.dist

  :white_check_mark: 6 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.arxiv
- python313Packages.arxiv.dist
- python314Packages.arxiv
- python314Packages.arxiv.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.papis
- python314Packages.papis.dist

  :white_check_mark: 6 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.arxiv
- python313Packages.arxiv.dist
- python314Packages.arxiv
- python314Packages.arxiv.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.arxiv
- python313Packages.arxiv.dist
- python314Packages.arxiv
- python314Packages.arxiv.dist
- python314Packages.papis
- python314Packages.papis.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.arxiv
- python313Packages.arxiv.dist
- python314Packages.arxiv
- python314Packages.arxiv.dist
- python314Packages.papis
- python314Packages.papis.dist

diff: https://github.com/lukasschwab/arxiv.py/compare/2.3.1...2.4.0

Error: failing test from `papis` dependency `isbnlib`
```
error: Cannot build '/nix/store/wklkdsk098zfavp2iwsqk6qj18lqf7ga-python3.14-isbnlib-3.10.14.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1kshvv2ialc8bvvpbmcbgzwkz0b6yzvd-python3.14-isbnlib-3.10.14-dist
         /nix/store/f4kjmdvnv17dqay48nz9fclj6dyj3c5w-python3.14-isbnlib-3.10.14
       Last 25 log lines:
       > /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/multiprocessing/popen_forkserver.py:47: in _launch
       >     reduction.dump(process_obj, buf)
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > obj = <Process name='Process-1' parent=295 initial>
       > file = <_io.BytesIO object at 0x7ffff545b510>, protocol = None
       >
       >     def dump(obj, file, protocol=None):
       >         '''Replacement for pickle.dump() using ForkingPickler.'''
       > >       ForkingPickler(file, protocol).dump(obj)
       > E       _pickle.PicklingError: Can't pickle local object <function multi.<locals>._worker at 0x7ffff5477c10>
       > E       when serializing dict item '_target'
       > E       when serializing multiprocessing.context.Process state
       > E       when serializing multiprocessing.context.Process object
       >
       > /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/multiprocessing/reduction.py:60: PicklingError
       > =============================== warnings summary ===============================
       > isbnlib/registry.py:6
       >   /build/source/isbnlib/registry.py:6: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
       >     from pkg_resources import iter_entry_points
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED isbnlib/test/test_vias.py::test_vias_multi - _pickle.PicklingError: Can't pickle local object <function multi.<locals>._...
       > ============ 1 failed, 51 passed, 12 deselected, 1 warning in 0.21s ============
       For full logs, run:
         nix log /nix/store/wklkdsk098zfavp2iwsqk6qj18lqf7ga-python3.14-isbnlib-3.10.14.drv
error: Cannot build '/nix/store/j727h7dqrzcvjcc0na9gvmj3hl9032nf-python3.14-papis-0.14.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s14mxvd0p7ccjs6gfgb9r7qwhcgqv817-python3.14-papis-0.14.1
         /nix/store/vz2ywkaalsbrk6yd68153xrrwkkkisq1-python3.14-papis-0.14.1-dist
```
