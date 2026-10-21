From: "temperaturethat" <temperaturethat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sunshine: migrate deprecated Avahi options
Date: Wed, 21 Oct 2026 13:00:03 +0000
Message-ID: <576824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576824
X-GitHub-Login: temperaturethat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace Sunshine's deprecated Avahi publishing options with `services.avahi.settings.publish`, following #521552.

Preserve `mkDefault` priorities and explicitly enable `publish-addresses`, which `publish.userServices = true` previously enabled implicitly.

Validation on x86_64-linux:
- Reproduced both warnings before the change; neither is present afterward.
- Evaluated default settings and ordinary user overrides.
- Built the generated `avahi-daemon.conf`; its store path is identical before and after the change.
- Evaluated `nixosTests.sunshine` successfully. The VM test was not run because this environment has no usable `/dev/kvm`.
- `nixfmt --check` and `git diff --check` pass.

Draft pending human review. Code, commit message, PR description, and validation harness were prepared with Hermes Agent (Nous Research), using gpt-6.1-sol. No human review or runtime streaming test is claimed.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576824
base-commit: d85a99edcdba35d9a9b9f9342821d2d33c575eb3
