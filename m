From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.liboqs-python: init at 0.16.0
Date: Sun, 30 Aug 2026 02:23:02 +0000
Message-ID: <557884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557884
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the official Python bindings for `liboqs`, which has been in nixpkgs since 2023.

I don't know if the right choice is to patch `liboqs-python` to facilitate finding `liboqs` as I've done here. As it is now, the original code (excerpt of `oqs/oqs.py`) is
```python
def _load_liboqs() -> ct.CDLL:
    if "OQS_INSTALL_PATH" in environ:
        oqs_install_dir = Path(environ["OQS_INSTALL_PATH"])
    else:
        home_dir = Path.home()
        oqs_install_dir = home_dir / "_oqs"
    # (...)
```
and we patch the last line to point to the right directory. We could alternatively patch [this line](https://github.com/open-quantum-safe/liboqs-python/blob/0f9e50bea240792b802a6e56f5e4d33a9ec0a6b0/oqs/oqs.py#L274) and add the right path as an 'additional searching path'.

Other comments:

- `liboqs-python` (version `0.16`) complains if it isn't given `liboqs` version `0.16`, although it doesn't decide to abort. Perhaps we should wait for #543164 to be merged?

- The dependency `tomli` is only used for Python < 3.11, while I believe nixpkgs only has Python >= 3.11, so there is no need to add it as a dependency.

- Regarding tests: I enabled pytestCheckHook, which required a new package, `pyasn1-alt-modules`. After packaging it, pytest gave some errors about some `yield`-s in test functions in `tests/test_kem.py`, so I ended up removing pytestCheckHook. I also got the same errors on Ubuntu in a container, so it seems like the library currently fails its tests.

- I haven't tested it on Darwin, although the bindings' readme says it should work fine there, too.

## Things done

- Built on platform:
  - [x] x86_64-linux (NixOS 26.05)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557884
base-commit: b50dff256bceefd44720e05d15bd94b29976a5fa
