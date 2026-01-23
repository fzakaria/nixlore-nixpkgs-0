From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Fri, 23 Jan 2026 18:32:05 +0000
Message-ID: <483135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service gitea-actions-runner has the option to provide a token using a file. But the file has to contain `TOKEN=` and either have to be globally viewable because the service is configured with DynamicUser or one has to overwrite the systemd service.

All of this makes it incompatible with sops and age.

## Things done

I have changed the way the tokenFile option works. Now LoadCredential will ensure that a file with the token is accessible by the systemd service gitea-actions-runner no matter the permissions set in sops or age.

This is not a breaking change since the token is only used once, and so if gitea-actions-runner is already registered, it does not need the file. However, it does change what the file should contain since the `TOKEN=` prefix is no longer required.

**Note:** I tried to see if `LoadCredential=` worked with `EnvironmentFile=` but it seems that `EnvironmentFile=` is handled before `LoadCredential=` so that did not work.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483135
base-commit: 0c434a538d1e44c23539ad5976771871a9e6bc2a
