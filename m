From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cudnn-frontend: make passthru.updateScript skip pre-releases
Date: Mon, 19 Oct 2026 11:12:02 +0000
Message-ID: <575954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Let's prevent the bot from opening PRs like https://github.com/NixOS/nixpkgs/pull/571741.

Tested:
```
❯ nix-update cudaPackages.cudnn-frontend -u
$ nix-instantiate --eval --json --strict /nix/store/hny99zipjb9091j715yi0l4v5v1s71fz-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /home/gaetan/nix/nixpkgs --argstr attribute '["cudaPackages", "cudnn-frontend"]' --arg isFlake false --arg sanitizePositions true
$ nix-shell --extra-experimental-features 'flakes nix-command' /home/gaetan/nix/nixpkgs/maintainers/scripts/update.nix --argstr package cudaPackages.cudnn-frontend --argstr skip-prompt true

Going to be running update for following packages:
 - cuda13.4-cudnn-frontend-1.31.0


Running update for:
Enqueuing group of 1 packages
 - cuda13.4-cudnn-frontend-1.31.0: UPDATING ...
 - cuda13.4-cudnn-frontend-1.31.0: DONE.

Packages updated!
$ nix-instantiate --eval --json --strict /nix/store/hny99zipjb9091j715yi0l4v5v1s71fz-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /home/gaetan/nix/nixpkgs --argstr attribute '["cudaPackages", "cudnn-frontend"]' --arg isFlake false --arg sanitizePositions true
Package maintainers:
  - Connor Baker (@ConnorBaker)
  - Gaetan Lepage (@GaetanLepage)
  - Else Someone (@SomeoneSerge)
  - Yuriy Taraday (@YorikSar)
  - Samuel Ainsworth (@samuela)
  - Ethan Carter Edwards (@ethancedwards8)
$ git -C /home/gaetan/nix/nixpkgs diff -- /home/gaetan/nix/nixpkgs/pkgs/development/cuda-modules/packages/cudnn-frontend
No changes detected, skipping remaining steps
```

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575954
base-commit: dc49b8f101799bdea8731f1ef85b35c8d5c5c7a8
