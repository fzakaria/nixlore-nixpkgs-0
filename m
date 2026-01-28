From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] offlineimap: 8.0.0 -> 8.0.1
Date: Wed, 28 Jan 2026 19:21:55 +0000
Message-ID: <484822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484822
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Since we use installer in `pypaInstallPhase`, we run into https://github.com/OfflineIMAP/offlineimap3/pull/225 and the fix applies verbatim.

For the `urllib3` dependency, although upstream [pins](https://github.com/OfflineIMAP/offlineimap3/blob/bcf2238db5ae6bbd241b05b2fb8efc1072b07193/pyproject.toml#L6) it to `urllib3~=1.25.9`, it's not actually used anywhere except this [contrib file](https://github.com/OfflineIMAP/offlineimap3/blob/master/contrib/internet-urllib3.py) so it's safe to relax. See https://github.com/OfflineIMAP/offlineimap3/pull/232.

We're currently adding `certifi` from `testinternet` and `pysocks` for the optional proxy feature. I don't see any reason not to add the other [optional dependencies](https://github.com/OfflineIMAP/offlineimap3/blob/bcf2238db5ae6bbd241b05b2fb8efc1072b07193/pyproject.toml#L49-L53) (`keyring`, `portalocker`, `gssapi`).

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484822
base-commit: 3f4a3c08f2f318ee29fc8a2689f390071a94aaf0
