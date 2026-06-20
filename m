From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sse-starlette: add missing dependency, fix cross
Date: Sat, 20 Jun 2026 02:05:08 +0000
Message-ID: <533476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533476
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.sse-starlette`, which would previously fail:

> Checking runtime dependencies for sse_starlette-3.2.0-py3-none-any.whl
>   - starlette not installed

In fact, non-cross builds would fail at runtime:
```
$ nix-build --expr 'with import ./. {}; python3.withPackages (ps: [ ps.sse-starlette])'
/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env
$ ./result/bin/python
>>> import sse_starlette
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import sse_starlette
  File "/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env/lib/python3.13/site-packages/sse_starlette/__init__.py", line 2, in <module>
    from sse_starlette.sse import EventSourceResponse
  File "/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env/lib/python3.13/site-packages/sse_starlette/sse.py", line 21, in <module>
    from starlette.background import BackgroundTask
ModuleNotFoundError: No module named 'starlette'
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533476
base-commit: 32ec6652750ef4736077d008430f5d518bf10af6
