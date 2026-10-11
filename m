From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Sun, 11 Oct 2026 19:52:07 +0000
Message-ID: <572933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add per-user tmp directories `/tmp/user/<uid>` enabled by new nixos option `boot.tmp.perUser`.

Implemented using pam module pam_tmpdir. It sets TMPDIR env variable and
creates `/tmp/user/<uid>` directory.

pam_tmpdir nixpkgs package was modified so the module calls suid binary on
nixos, instead of unprivileged binary from nix store.

Before that PR, PAM module from `pam_tmpdir` package called `pam-tmpdir-helper` binary from `/nix/store`. But on the original debian package that binary was suid. This PR modifies `pam_tmpdir` package, and now that package it not usable outside of the associated nixos module.

Instead of modifing the existing `pam_tmpdir` package I can also create a new package for the purpose of implementing `boot.tmp.perUser`. But I'm not sure if that's needed, was anyone even using that package as is? From my testing PAM runs modules with user's privileges, so even if someone tried to configure that PAM module on their own, it only worked for the `root` user without patching the package. It might have also worked if `/tmp/user` directory was pre-created with permissions allowing any user to create directories, but that setup is insecure.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572933
base-commit: 53bdcd7f46f825f865b80d6be3d7b6c8c8a282cf
