From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 15:57:14 +0000
Message-ID: <544908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds noctalia v5, which is a rewrite of noctalia-shell. It doesn't share any code or dependencies with v4/noctalia-shell, and they have intentionally said it's separate from v4, so this is a new package rather than an update.

Some notes:
- Compared to noctalia-shell, this package doesn't have any of the same flags for optionally including dependencies that it would shell out to since pretty much all functionality has been moved into the binary itself.
- It still wraps ddcutil and wlr-randr but it handles their absence gracefully, so I decided against copying the noctalia-shell module and adding options to include them as dependencies since I think that should be handled at the nixOS module level, but if that's wrong then I can change it
- The beta releases are tagged as 5.0.0-beta.N, so the upgrade script passes the unstable flag and there's a regex for v5 so any v4 tags won't be matched (they're in the same repo).
- postPatch removes `-march=native -mtune=native` to avoid builds targeting specific CPUs and ensure reproducibility

I tested by building on x86_64-linux and running the binary in my Wayland session, and since I'm already using noctalia v5 via flake input there was already configured settings and plugins for it to interact with, which all worked fine. Also testing installing a plugin which works.

cc @spacedentist (maintainer of noctalia-shell)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/544908
base-commit: be05a0d9227135d668f4b791a4f0dbb641ac0a01
