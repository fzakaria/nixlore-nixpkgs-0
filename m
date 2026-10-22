From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.typer: fix test_file_error with many xdist workers
Date: Thu, 22 Oct 2026 06:50:50 +0000
Message-ID: <577207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577207
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/test_types_file.py::test_file_error` fails whenever the build has 11 or more cores.

The test checks that the file name `cannot-open.txt` appears in typer's error panel, which rich renders 80 columns wide. The file lives under pytest's `tmp_path`, which includes the pytest-xdist worker id (`/build/pytest-of-nixbld/pytest-0/popen-gwN/test_file_error0/cannot-open.txt`). From worker `gw10` on, the path is one character longer, and rich wraps it in the middle of the file name:

```
│ '/build/pytest-of-nixbld/pytest-0/popen-gw10/test_file_error0/cannot-open.tx │
│ t': unknown error                                                            │
```

`pytest-xdist`'s setup hook passes `--numprocesses=$NIX_BUILD_CORES`. Hydra builds typer with 2 workers, so it passes there. Builds with 11 or more cores fail. I reproduced the failure with 32 workers on x86_64-linux and 20 on aarch64-linux.

Upstream's [`scripts/test.sh`](https://github.com/fastapi/typer/blob/master/scripts/test.sh) runs pytest with `TERMINAL_WIDTH=3000` set, so the panel never wraps there. This sets the same variable in `preCheck`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Built `python313Packages.typer` and `python314Packages.typer` on x86_64-linux with 32 xdist workers: 1373 passed, 28 skipped, 2 xfailed. Without the change, the same build gives 1 failed (`test_file_error`), 1372 passed.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577207
base-commit: 0f1c0d08019937f59fbb652900c51b4d219e0cf8
