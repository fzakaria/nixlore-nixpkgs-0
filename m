From: "sonic182" <sonic182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.aiosonic: 0.31.1 -> 1.4.1, onecache: 0.8.1 -> 0.10.0
Date: Tue, 13 Oct 2026 14:44:38 +0000
Message-ID: <573620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573620
X-GitHub-Login: sonic182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates aiosonic and its dependency onecache, and adds me (the upstream author of both) as maintainer of both.

- onecache 0.8.1 -> 0.10.0: https://github.com/sonic182/onecache/blob/0.10.0/CHANGELOG.md
  Since 0.9.0 the build backend is setuptools + Cython with an optional compiled core. The derivation sets `ONECACHE_REQUIRE_EXTENSIONS` so a failed extension build fails the build instead of falling back to pure Python, and the tests run against the installed package. aiosonic is the only package in nixpkgs that uses onecache.
- aiosonic 0.31.1 -> 1.4.1: https://github.com/sonic182/aiosonic/blob/1.4.1/CHANGELOG.md
  It needs onecache 0.10 and h2 >= 4.4.1. The test dependencies changed (pytest-aiohttp -> pytest-asyncio, plus pytest-timeout and aiodns; aiohttp, httpx, requests and uvicorn are no longer used).
  The old "require network access" list was really a resolver issue, fixed in 1.3.3 (https://github.com/sonic182/aiosonic/issues/644), so those tests run again. Only the proxy tests, `tests/test_sse.py` and `tests/test_aiosonic_ws.py` stay disabled.

Testing (x86_64-linux, sandboxed `nix-build` in the `nixos/nix` docker image): onecache 30 tests pass; aiosonic 233 pass (Python 3.13 and 3.14).

AI disclosure: Claude Code (Claude Opus 5.5, with Claude Haiku 5.5 subagents) was used to write the changes, run the builds and the smoke test, and draft this description. I reviewed the changes and results.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573620
base-commit: 8c5309e8f1d798971d14be8ea6245236036432c2
