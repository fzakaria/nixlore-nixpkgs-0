From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [25.11] etcd*: bump
Date: Mon, 08 Jun 2026 18:43:39 +0000
Message-ID: <529624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529624
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/516214 and https://github.com/NixOS/nixpkgs/pull/526883 in order to get (the final) security updates and bugfixes for 25.11

Automation disclosure: I just looked at the histories for both 25.11 and 26.05, found out where they diverged, and created this PR by deducing this command: `git cherry-pick -x 59c09fc771c7f653c09dd42703d32adb1dfa6009 359ebedfa2248ca0dd93754cc442812cab12e1cd ecc62941b65ca1630919bf135e7d366598374ef5 ad5451d16746cef5bda0b2b7a471e766e5f1a41d 4c344cdeae8d1a1f32f774d33ae48eb1fc6fa1ad 1eae869c69e69c8c661b77c4442308e590357437  8487e31f4c1a79da15f61eeb141e6698b30e516f 891682df55356e05e0ffbd9222ee8f8355a141fd f25166ddca8fed8b65d3b549c831f62b4cd96845`, so I myself did basically nothing 😅

Tested with `for i in 4 5 6; do nix-build -A nixosTests.etcd.3_$i; done`.

(regarding commit verification status: I moved to a different gpg key under a different email that's also registered with my gh account but for some reason gh doesn't understand that)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529624
base-commit: a9263149909213e92d7d731cc3320b6ac213d43e
