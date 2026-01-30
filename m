From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Contracts rfc functions
Date: Fri, 30 Jan 2026 20:04:46 +0000
Message-ID: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second draft PR for showing implementation of the https://github.com/NixOS/rfcs/pull/189 as well as 2 contracts example. I did not implement here the streaming backup service because it felt redundant and I rather had this PR published ASAP.

This PR is a sibling to the earlier #432529 PR. It is also incompatible with that PR. I personally prefer this implementation which is much closer to what I have in my SelfHostBlocks project. It is simpler to understand, does not lead to infinite recursions at the slightest mistake and the documentation just fine. I actually followed how modular services did it.

I purposely split the PR into similar commits as the #432529 one to allow easier apples to apples comparison.

What it does better than the first PR is:
- Documentation can be built just fine. I copied screenshots here under so you can have a look.
- When the user messes up, the error message is _not_ an infinite recursion. It’s not to say the error message is great but it’s better than infinite recursion.
- The default values set from a consumer can be accessed from within the global config. This was not the case is the first PR.

   For example take this commit in the first PR https://github.com/NixOS/nixpkgs/pull/432529/changes/80ec05ca39cadf3ea9da10afcf64205b35e7828d where we are required to define the default values from within the config of the submodule. The reason is that otherwise the values of the input attrset are not accessible. It is not at all the style used in nixpkgs so it feels awkward.

   Vs the same commit in this PR https://github.com/NixOS/nixpkgs/pull/485453/changes/c6776a6f2ae90b3ece047b9a071071d9f04b2c86?w=1 which is in the normal style of nixpkgs.

Commands that work in the PR are:

- [x] build manual: (cd nixos/; nix-build release.nix -A manual.x86_64-linux)
- [x] nix-build -A nixosTests.contracts-filebackup-restic
- [x] nix-build -A nixosTests.contracts-secrets-hardcoded-secret
- [x] nix-build -A nixosTests.restic
- [x] nix-build -A nixosTests.stash

Here are screenshots from the manual
**contracts**
https://github.com/user-attachments/assets/497818f7-d935-4101-9201-9bff1a51d1c4
https://github.com/user-attachments/assets/4a79f51f-b02e-4a44-a51f-4eefd41a1d72
https://github.com/user-attachments/assets/fba13712-c76d-4ae6-8e1b-72a739d42d9b
https://github.com/user-attachments/assets/ab9fe54f-5a77-42b6-85c0-b42a60fe6b3e
**services.restic.fileBackups**
https://github.com/user-attachments/assets/b017675a-5a72-4cf4-87c4-4a426c7dedf6
https://github.com/user-attachments/assets/4e49ff5a-d587-4c69-a5ef-4dc869c1866e
**services.nextcloud.fileBackup**
https://github.com/user-attachments/assets/067cb7e1-0e92-4392-91a0-4fcb4e33c211
https://github.com/user-attachments/assets/86fe508e-6e84-4632-8557-3c124a0d7b4a
https://github.com/user-attachments/assets/a7d33e64-10cf-4765-9a8c-55e15f6c6b79

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485453
base-commit: 038e18f1bd7300cd438a04749dd88d3bc47ad8ca
