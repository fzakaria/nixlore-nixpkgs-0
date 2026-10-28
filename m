From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] music-assistant: update option format of Avahi module
Date: Wed, 28 Oct 2026 16:10:37 +0000
Message-ID: <580111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580111
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the music-assistant module's deprecated Avahi publishing options with `services.avahi.settings.publish`, following #521552. Enabling the `airplay_receiver` provider currently produces two evaluation warnings:
```
The option `services.avahi.publish.enable` is obsolete. Use
`services.avahi.settings.publish."disable-publishing" = false;` instead.
The option `services.avahi.publish.userServices` is obsolete. Use
`services.avahi.settings.publish.disable-user-service-publishing = false;`
and `services.avahi.settings.publish.publish-addresses = true;` instead.
```
`publish-addresses` is set explicitly, because `publish.userServices = true` used to turn it on implicitly. The new values use `mkDefault`, so users can still override them.

Validation on x86_64-linux, evaluating a minimal configuration with `services.music-assistant.providers = [ "airplay_receiver" ]` against this branch and its merge base:

- Both warnings appear on the merge base, and neither appears with this change.
- The generated `avahi-daemon.conf` is the same store path before and after, so the effective daemon configuration is unchanged.
- A user override (`services.avahi.settings.publish.publish-addresses = false`) gives the same result before and after.
- `nixosTests.music-assistant` evaluates. I didn't run it, because it doesn't enable `airplay_receiver` and so never reaches this code.
- `nixfmt --check` and `git diff --check` pass.

This description was drafted with Claude Code, which also ran the validation above. I wrote the code change and reviewed the description.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580111
base-commit: ae265f144f5b54a391e136f976ec7de2cb42af6d
