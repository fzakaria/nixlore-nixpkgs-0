From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers/scripts: format with treefmt config
Date: Wed, 19 Aug 2026 23:15:02 +0000
Message-ID: <554512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554512
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3811745091 \
Prior art: 37aac0fb06e2ca890d463b35af6d45bad44a9f91

Scripts should avoid running formatters directly. If possible, we should always use `treefmt` as configured by CI.
1. The `nixfmt` used may be a different version to the one pinned by CI
2. Nixpkgs' treefmt applies _multiple_ formatting tools on `*.nix` files
3. Nixpkgs' treefmt applies non-default config to some formatting tools

One way to handle this would be to have multiple chained `nix-shell` shebangs, however that's a little messy and also makes enabling `--pure` a bit awkward.
A more robust approach, recommended by https://github.com/NixOS/nixpkgs/issues/425551, is to use an explicit `mkShell` expression via `nix-shell`'s `-E` flag.
In addition to allowing arbitrary expressions like `(import ../../ci {}).fmt.pkg`, another major advantage of `-E 'import ../.. {}` over `-I nixpkgs=.` is that paths resolve consistently regardless of where the script is run from; `-I` resolves relative to the CWD, while `-E` resolves relative to the script file.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran the affected scripts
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
GitHub: https://github.com/NixOS/nixpkgs/pull/554512
base-commit: 9ce819164bd10deb4ec019b8534c19316bd5b44f
