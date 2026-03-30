From: "andoniaf" <andoniaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prowler: add updateScript
Date: Mon, 30 Mar 2026 13:29:18 +0000
Message-ID: <504995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504995
X-GitHub-Login: andoniaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `passthru.updateScript = nix-update-script { }` to [Prowler](https://github.com/prowler-cloud/prowler) so `r-ryantm` has a `nix-update`-based path for future version bumps.

Rebased onto current master. This PR originally also bumped 5.12.3 → 5.14.2, but that was superseded by #535645 (merged), and master is now at 5.39.1 with every dependency this PR added already present and the `python3.override` / `pydantic_1` workaround already removed. The only surviving change is the `updateScript`, so the diff is now a single file, 3 added lines.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

**Verification notes:** `passthru` additions do not change the derivation, so `nix-build -A prowler` on aarch64-darwin is a cache hit against master's output; `./result/bin/prowler --version` reports `Prowler 5.39.1`. `nix-instantiate --eval -A prowler.updateScript` resolves to the `nix-update` command, and `nix fmt` on the file is a no-op. `nixpkgs-review` was not run — Prowler has no reverse dependencies in nixpkgs.

The branch name still says `5.14.2`; renaming it would close this PR, so it is left as is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504995
base-commit: b133fc376a6a94f7663dea149f2f4ddfb1067d9a
