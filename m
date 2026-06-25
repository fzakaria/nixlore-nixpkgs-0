From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hydrogen-web{,-unwrapped}: migrate to by-name, refactor
Date: Thu, 25 Jun 2026 21:45:17 +0000
Message-ID: <535401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535401
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `hydrogen-web` by moving and updating its Nix expressions, improving configuration handling, and enabling stricter derivation attributes. The changes enhance maintainability and ensure the build uses more modern and robust Nix features.

**Refactoring and File Structure:**

* Renamed and moved `hydrogen-web-unwrapped` and `hydrogen-web` package definitions from `pkgs/applications/networking/instant-messengers/hydrogen-web/` to the new location `pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix` and `pkgs/by-name/hy/hydrogen-web/package.nix`, respectively, and removed their references from `all-packages.nix`.

**Build Improvements:**

* Enabled `strictDeps` and `__structuredAttrs` in both `hydrogen-web-unwrapped` and `hydrogen-web` derivations to improve build purity and future compatibility. [[1]](diffhunk://#diff-9db1c15a4f53cef1f75e6049510fdc6a51a975459b500923c56cf445cbeb8031R16-R22) [[2]](diffhunk://#diff-50fc77006aaf05c124627bf1cfceabfb9bf32a812a8f141ba4fc6e5ab67d7cbaL5-R18)
* Updated the Git fetcher in `hydrogen-web-unwrapped` to use the `tag` attribute instead of `rev`, aligning with best practices for version pinning.

**Configuration Handling:**

* Refactored the configuration logic in `hydrogen-web` to accept a `config` argument, defaulting `conf` to `config.hydrogen-web.conf` if present, for more flexible and explicit configuration management.

**Code Modernization:**

* Updated the `stdenv.mkDerivation` usage to the lambda form (`stdenv.mkDerivation (finalAttrs: { ... })`) for better attribute handling and future Nix compatibility.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535401
base-commit: 63d7059fe78d6f944756626baf377d3aaa0f1f6a
