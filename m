From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pam: adding assertion for use of googleAuthenticator
Date: Fri, 23 Jan 2026 11:35:37 +0000
Message-ID: <483040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483040
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the use of googleAuthenticator with openssh requires PasswordAuthentication to not be disabled. If it is it will silently fail to write the relevant entries to the sshd pam config.

This is supposed to provide clearer and faster feedback for this particular setup.
I do think it would be nice to solve this issue more deeply, but I understand that changes to pam.nix might be tricky,
so as a pragmatic first step this should already be a mild improvement.

I didn't add any tests because there was no place yet for such small assertion tests and I didn't feel like it's worth starting for this one.

https://github.com/NixOS/nixpkgs/issues/115044

cc @curbengh 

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483040
base-commit: 0298fc501eb1d7c33c31b5e295cd4494c58983e6
