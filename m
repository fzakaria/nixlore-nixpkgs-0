From: "ann9cht" <ann9cht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sunshine: migrate avahi publish options to settings
Date: Thu, 22 Oct 2026 10:27:52 +0000
Message-ID: <577274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577274
X-GitHub-Login: ann9cht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.sunshine` still sets the obsolete `services.avahi.publish.enable` and `services.avahi.publish.userServices` options, so enabling the module triggers evaluation warnings:

```
evaluation warning: The option `services.avahi.publish.enable` is obsolete. Use
                    `services.avahi.settings.publish."disable-publishing" = false;` instead.
evaluation warning: The option `services.avahi.publish.userServices` is obsolete. Use
                    `services.avahi.settings.publish.disable-user-service-publishing = false;`
                    and `services.avahi.settings.publish.publish-addresses = true;` instead.
```

This PR migrates the module to the new `services.avahi.settings.publish` options, following the replacements suggested by the warnings:

- `publish.enable = mkDefault true` -> `settings.publish.disable-publishing = mkDefault false`
- `publish.userServices = mkDefault true` -> `settings.publish.disable-user-service-publishing = mkDefault false` and `settings.publish.publish-addresses = mkDefault true`

`mkDefault` is kept so users can still override these values. There is no change in behaviour, only the removal of the warnings.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577274
base-commit: 8c50f5fd8d07ea325e0b0cac8cf124d38defe772
