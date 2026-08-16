From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitbake-setup: init at 2.19.0
Date: Sun, 16 Aug 2026 01:55:36 +0000
Message-ID: <553184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553184
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bitbake-setup` is the OpenEmbedded utility that creates a BitBake build environment from a published configuration. It replaces the manual `git clone` plus `oe-init-build-env` sequence: it fetches the configuration registry, lets you pick a configuration, clones the layers, and writes the build directory.

- Homepage: https://git.openembedded.org/bitbake/
- Documentation: https://docs.yoctoproject.org/bitbake/bitbake-user-manual/bitbake-user-manual-environment-setup.html
- PyPI: https://pypi.org/project/bitbake-setup/

### Packaging notes

**The source is the PyPI wheel.** PyPI publishes no sdist. The Git repository has no build files at the `2.19.0` tag; upstream added `packaging-pypi/bitbake-setup/` after that tag, and that directory assembles the distribution with a script that copies `lib/bb` and `bin/bitbake-setup` into a workspace rather than shipping a buildable source tree. The wheel is the only released source, so the package sets `format = "wheel"`.

**No Python dependencies.** The wheel bundles the whole BitBake `bb` library, including its vendored `bs4`, `ply` and `progressbar`. Upstream declares an empty `[project] dependencies` list.

**`git` at runtime.** The tool runs `git` to fetch the configuration registry and the layers, so the wrapper adds `git` to `PATH`.

**Update script.** `nix-update` cannot read the version from a `files.pythonhosted.org` wheel URL, so `extraArgs` pass `mirror://pypi/b/bitbake_setup/` instead. I verified that this resolves 2.19.0 from PyPI.

### Verification

- `nix-build -A bitbake-setup` succeeds.
- `versionCheckHook` passes; `bitbake-setup --version` reports `bitbake-setup 2.19.0`.
- `pythonImportsCheck` passes.
- `bitbake-setup list` works with an empty `PATH` and lists the four upstream configurations, which confirms the `git` wrapper.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Assisted-by: Claude Code (claude-opus-5)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553184
base-commit: 5432e453daa58fb07d2f948e7ea4032b8802bb1e
