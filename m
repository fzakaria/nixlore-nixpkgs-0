From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Tue, 25 Aug 2026 01:06:25 +0000
Message-ID: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm writes a temporary store path and timestamps into `node_modules/.modules.yaml` and `.pnpm-workspace-state-v1.json`, so a package that keeps `node_modules` in its output is not reproducible unless it deletes both. Deleting them by hand, as eleven packages do, is easy to get wrong: emmet-language-server deletes only `.modules.yaml` and still fails `nix-build --check`.

Reproducibility check on `emmet-language-server`
At the base, ea9e3ef341e1:
```console
$ nix-build --check -A emmet-language-server --no-out-link
error: derivation '/nix/store/6b1b2vyrq7is5ijdjs8c1frl04220f4g-emmet-language-server-2.8.0.drv' may not be deterministic: output "/nix/store/3xlvly6x87948bj0s58hirswagfkgr4b-emmet-language-server-2.8.0" differs
```
With this branch, `nix-build --check` passes. Each of the ten edited packages builds without the files.

On this push, `nixpkgs-review` built 412 of 420 packages on x86_64-linux, and the other 8 also fail at the base.

This description and the manual text were written in part with Claude Code (Claude Opus 5, `claude-opus-5`; Claude Opus 5.5, `claude-opus-5-5`; Claude Fable 5, `claude-fable-5`). The commits have `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556271
base-commit: aa37ec767c930d8f767695d9057a36f6403522fc
