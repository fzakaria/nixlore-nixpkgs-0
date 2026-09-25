From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.buildstream-plugins: add per-plugin optional-dependencies
Date: Fri, 25 Sep 2026 13:31:42 +0000
Message-ID: <566852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566852
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`buildstream-plugins` bundles several BuildStream source/element plugins in
one Python distribution. Two of them need extra Python packages that most
users of the other plugins don't need:

- the `cargo` source needs `tomli` on Python < 3.11 (stdlib `tomllib` covers
  it from 3.11 onwards) — this matches upstream's own `extras_require` in
  `setup.py`.
- the `docker` source needs `requests` — documented in upstream's
  `requirements/plugin-requirements.txt` as "necessary for specific plugins,
  but aren't required for buildstream-plugins to be installed", but never
  wired into `extras_require` there.

Previously neither was pulled in at all, so using the `docker` source (or
`cargo` on Python < 3.11) would fail at runtime with a missing-module error.
This exposes them as `optional-dependencies.docker` / `optional-dependencies.cargo`
so consumers only pull in what the source/element they actually use needs,
instead of forcing `requests`/`tomli` onto every user of the package.

All other bundled plugins (`autotools`, `cmake`, `make`, `meson`, `pip`,
`setuptools` elements; `bzr`, `git`, `patch`, `pip` sources; both
sourcemirrors) only import from `buildstream` itself, so nothing else needed
to change for them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Verified locally that `python3Packages.buildstream-plugins` still builds and
`pythonImportsCheck` passes, that `buildstream` (which depends on this
package) still evaluates, and that `optional-dependencies.docker` resolves to
`requests` while `optional-dependencies.cargo` correctly resolves to an empty
list on the current default Python (>= 3.11).

**AI disclosure:** Claude Code (Sonnet 5) was used to inspect the upstream
`buildstream-plugins` source (imports and `requirements/plugin-requirements.txt`)
to determine the correct per-plugin dependency split, and to draft the code
change and this PR description. I reviewed the diff and the verification
steps above before submitting. See the `Assisted-by:` trailer on the commit.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566852
base-commit: 751359fcc0ce04884131e00a1d53ea9304ac9d54
