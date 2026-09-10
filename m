From: "jfkapcba" <jfkapcba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netexec: fix broken ldap protocol
Date: Thu, 10 Sep 2026 20:35:57 +0000
Message-ID: <561993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561993
X-GitHub-Login: jfkapcba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #561330 (that PR could not be reopened after a force-push).

netexec pins impacket to the fortra commit `caba5fac` (0.14.0), but the recorded
`hash` was actually impacket 0.13.0's. Since `fetchFromGitHub` is content-addressed
by `hash`, Nix serves the cached 0.13.0 source and ignores `rev`, so netexec ships
impacket 0.13.0. That version's `LDAPConnection.__init__` has no `signing` argument,
so every `nxc ldap` run fails with:

    TypeError: LDAPConnection.__init__() got an unexpected keyword argument 'signing'

Fix:
- Correct the impacket `hash` so the intended 0.14.0 (`caba5fac`) is actually fetched.
- `certipy-ad` still constrains `impacket~=0.13.0`; relax it so the closure builds
  against 0.14.0.

AI assistance: this change was prepared with the help of Claude Code (Claude Opus 5);
it was manually reviewed and verified (build + `nxc ldap` runtime check). Disclosed
per the automation/AI policy via the `Assisted-by:` trailer on the commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561993
base-commit: 39a2a63c8033432ec81f36f004784a792b187aef
