From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nautilus-python: 4.1.0 -> 4.2.0
Date: Mon, 14 Sep 2026 08:22:16 +0000
Message-ID: <563131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563131
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python extensions for Nautilus stopped loading on my machines a while ago. The "Open in Ghostty" context menu entry was simply gone, with nothing in the logs.

Turns out nautilus-python called `Py_Initialize()` without any configuration, so CPython went looking for `python3` on `PATH` and took the first hit to find its standard library. With a uv, pyenv or conda shim ahead of the nixpkgs interpreter, that stdlib doesn't match the libpython that was loaded, `import gi` fails, and Nautilus quietly loads no Python extension at all. Since python3 moved to 3.14 this is easy to hit.

The fix went upstream as [GNOME/nautilus-python!18](https://gitlab.gnome.org/GNOME/nautilus-python/-/merge_requests/18) and is part of the 4.2.0 release tagged yesterday, so this PR is now a plain version bump. 4.2.0 pins the embedded interpreter to the Python the module was built against and registers each extension module only once, which also removes the duplicate menu items an extension reachable from several search directories used to produce. The existing `fix-paths.patch` still applies.

Changes: https://gitlab.gnome.org/GNOME/nautilus-python/-/compare/4.1.0...4.2.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563131
base-commit: 5c5a02c7416078a09086be7a957ee8b5d3234607
