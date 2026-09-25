From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] docs: Prefer `socat` over `telnet` for interactive PDB sessions in NixOS tests
Date: Fri, 25 Sep 2026 12:54:56 +0000
Message-ID: <566839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566839
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While learning how to use `nix`/NixOS and NixOS tests, I spent some time in the past days understanding how to debug various parts of the process. As part of this, I discovered that one can run interactive debug sessions inside NixOS tests using `pdb`. However, the mentioned `telnet` command doesn't seem to handle characters outside the ASCII range well. As a consequence, one cannot use arrow keys to browse the input history, for example.

The [upstream `remote-pdb` docs][1] mention `socat` as alternative to `telnet`, which can be configured to use `readline` for a pleasant interactive user experience. `socat` is available on the test controller anyway (apparently for connecting to systemd-nspawn containers), so I have updated the docs to prefer this.

As far as I can tell based on `git blame`, the `inetutils` package was only used to provide the `telnet` binary for starting the PDB session. Since now `socat` is used for this purpose, the package can probably be removed.

[1]: //pypi.org/project/remote-pdb/

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566839
base-commit: e555a5305c72676b136e8ca6293b31ebc951fddd
