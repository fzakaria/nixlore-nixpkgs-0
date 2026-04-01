From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tfenv: init at 3.0.0
Date: Wed, 01 Apr 2026 10:35:55 +0000
Message-ID: <505660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505660
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [tfenv](https://github.com/tfutils/tfenv), a Terraform version manager (bash-based, similar in spirit to rbenv).

- Install layout mirrors upstream: `bin/`, `lib/`, `libexec/`, `share/`, plus `CHANGELOG.md` at the store root so `tfenv --version` works.
- Wrap `bin` and `libexec` scripts with common runtime tools (`curl`, `unzip`, GNU grep/sed/awk, `coreutils`).
- `passthru.updateScript` via `nix-update-script` for r-ryantm / manual `nix-update`.

**Usage**

- `environment.systemPackages` / `home.packages`: add `pkgs.tfenv`.
- Put `$out/bin` on `PATH` (or rely on the profile), then use `tfenv install`, `tfenv use`, and the `terraform` shim as in upstream docs. Versions and state live under tfenv’s config (e.g. `TFENV_CONFIG_DIR` / default under the user’s home), not inside the nix store for installed Terraform binaries.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505660
base-commit: de8dbfaf15a3974df6e069633f26a8ae7309e4fe
