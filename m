From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Wed, 22 Apr 2026 21:40:03 +0000
Message-ID: <512541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In containers, it can be reasonable to have no interactive logins at all  and to run the container entirely 'lights out'. In this setting, PAM is  dead weight, and adds considerably to container image size (mostly by  bringing other things in to the closure). However, presently, there's no  way to get rid of it.

This change adds the coarse tool of entirely disabling PAM. Because  other settings (desktops and servers) likely don't want to be twiddling  this, a warning is added. That _could_ be an assertion, but I reasoned  that there might be odd cases where it's desired - and not having PAM is  not something that entirely disables the system, so a hard assertion  feels wrong. I am also trying not to get sucked in to the morass of  reforming pam.nix more broadly to make it less cumbersome, hence the  coarsity of the setting.

The diff is slightly annoying to read due to a formatting change caused by the extra layers of wrapping, but there aren't any semantic changes in the config payload.

I don't know how to predict if this ought to be targetting master or staging-nixos. I'm happy to retarget if master is wrong!

## Things done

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
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512541
base-commit: 489e18c60c1f2b26014b652abac918910c19cd5f
