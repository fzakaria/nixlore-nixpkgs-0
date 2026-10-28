From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sunshine: fix evaluation warnings after avahi settings move
Date: Wed, 28 Oct 2026 13:50:33 +0000
Message-ID: <580063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580063
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.avahi.publish.enable` and `services.avahi.publish.userServices` became obsolete when the avahi module was migrated to `settings` in #521552, so **every** configuration with `services.sunshine.enable = true;` emits two evaluation warnings:
```
evaluation warning: The option `services.avahi.publish.enable` is obsolete. Use
                    `services.avahi.settings.publish."disable-publishing" = false;` instead.
evaluation warning: The option `services.avahi.publish.userServices` is obsolete. Use
                    `services.avahi.settings.publish.disable-user-service-publishing = false;`
                    and `services.avahi.settings.publish.publish-addresses = true;` instead.
```
This switches the module to the replacement options, the same way it was already done for wivrn (#577970) and ipp-usb (#577437). The values keep their `mkDefault` priority so they stay overridable exactly as before, and `publish-addresses = true` is now written out explicitly (it used to be implied by `publish.userServices = true`).

Things done / verified on x86_64-linux:

- Both warnings reproduced with `services.sunshine.enable = true;` before the change, and `config.warnings == [ ]` afterwards (also with `services.avahi.enable = false;` and with a user override of `services.avahi.settings.publish.*`).
- The effective `services.avahi.settings.publish` values are unchanged: `disable-publishing = false`, `disable-user-service-publishing = false`, `publish-addresses = true`.
- `nixosTests.sunshine` evaluates to a byte-identical derivation before and after the change (`km317gcxyg8pslglm75h2f6bz8dz0w7g-vm-test-run-sunshine.drv`), so the test result is unaffected; I did not re-run the VM locally because building it here means rebuilding the toolchain from source.
- `nixfmt --check` passes on the changed file.

Note: #576824 contains the identical diff — keeping whichever gets there first is fine, closing this one works too.

Disclosure: the change, commit message and this summary were produced with the pi coding agent (local model `qwen3.8-flash-next`, see the `Assisted-by:` trailer) and reviewed by me; the verification steps above were run manually.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580063
base-commit: 3e80146184cb3453db3423c422665335e9361e2f
