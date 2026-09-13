From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages.lispy: restore package requirements
Date: Sun, 13 Sep 2026 13:25:15 +0000
Message-ID: <562889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562889
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MELPA's package-build stopped reading `<name>-pkg.el` as a metadata source (melpa/melpa@ce48c8475144800fc1150607353df958afadf2ed). lispy only declares its dependencies in `lispy-pkg.el`, so MELPA's `archive.json` now lists no deps for it, and byte-compilation fails:
```
Error: file-missing ("Cannot open load file" "No such file or directory" "swiper")
```
emacs-overlay already ships that data, so its users hit this today, and nixpkgs will once the MELPA recipes are refreshed (e.g. #562769). lispy's upstream has been inactive since 2023, and emacs-overlay prefers such overrides to live in nixpkgs (nix-community/emacs-overlay#552), so this adds the dependencies to the existing lispy override.

Tested by building `emacsPackages.melpaPackages.lispy` from this branch with emacs-overlay's `overlays/package.nix` applied: it fails with the error above without this change and builds with it. Until the recipes are refreshed, the dependencies are listed twice in `packageRequires`, which is harmless.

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

Investigation, the change, and this description were prepared with Claude Code (Claude Opus 5) and reviewed by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/562889
base-commit: 711271be32db09e98ff280ced17b8774d895ab1b
