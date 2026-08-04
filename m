From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 15:14:31 +0000
Message-ID: <549179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale behind this PR is explained in the two commit messages.

I wasn't sure if the "security" label is appropriate since this is in the end more proactive caution then any active security risk as-is, feel free to remove it again.

### [tree-wide: mark packages using the AUR for src as insecure](https://github.com/NixOS/nixpkgs/commit/61b89f4d38d91173b003396d4d8288deb5cebd0d)

urxvt-vtwheel and wemeet have sources directly fetched from the AUR.
The AUR has been compromised numerous times over the last months and as such there is a high risk of
malware accidentally being included with these packages on future updates. As such these have been
marked as insecure.

With gtkimageview it is unclear if the sources also come from the AUR, it is not a normal package
listed in the package repository, only a package in the AUR, yet its sources are fetched from
sources.archlinux.org. Since its unclear, it has also been marked insecure.

### [tree-wide: vendor patches and small files fetched from the AUR](https://github.com/NixOS/nixpkgs/commit/44cfb2b9d20b5eea5f0b3be347b98726a543a247)

Since the AUR has been victim of numerous malware campaigns over the last couple
of months and currently lacks procedures to prevent these attacks from happening again,
all patches and small files currently fetched from the AUR are vendored with this commit.

All files are stored in the same format as their original fetchers would have stored
them in the Nix store.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549179
base-commit: b4a6f09534cb331dad8f5df8c10a6b9b90d5586f
