From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/test-driver: deprecate start(allow_reboot) for start_and_allow_reboot()
Date: Sun, 27 Sep 2026 16:46:32 +0000
Message-ID: <567558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567558
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasoning is that with the introduction of the new machine type & the common machine super class & its reference documentation generation for the NixOS manual, the `allow_reboot` arg was no longer documented. This is because the parent method, without that arg, is now mentioned.

In accordance with the maintainers & to improve the API design, a new method is introduced, which again gets mentioned by the doc generation, and the `allow_reboot` arg is deprecated, but still understood.

A warning will be issued when the `allow_reboot` arg is used.

Usages inside of nixpkgs are updated as well.

The manual now describes the new function as expected, which fixes #554658:

https://github.com/user-attachments/assets/7dd3e27d-87c5-420f-8f12-01964e3f254f

I hopefully ran all updated NixOS tests to verify that they still work, with following command:
```
parallel -j 1 echo {} \; nix build .#nixosTests.{} ::: {activation-nix-channel,login,login-nosuid,qbittorrent,rauc,scion-freestanding-deployment,systemd,systemd-boot.basic,systemd-repart.basic,tzpfms}
```
`nixosTests.rauc` failed to evaluate, through it fails before my commits with the same error message.

## Things done

- Built on platform:
  - [x] x86_64-linux (manual & affected NixOS tests)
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
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567558
base-commit: f709d88f5439555113b4c059696f0d9d0d71a4cf
