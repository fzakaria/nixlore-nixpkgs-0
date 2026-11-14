From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/greetd: start a session without shadow's login PAM service
Date: Sat, 14 Nov 2026 01:44:24 +0000
Message-ID: <587932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587932
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #526154 the greetd PAM service only delegates to the `login`
service, which is defined by the shadow module. With
`security.shadow.enable = false` (#312187) there is no `login` service,
so greetd fails with `pam_acct_mgmt: PERM_DENIED` and
`nixosTests.greetd-no-shadow` has failed on Hydra since
(e.g. https://hydra.nixos.org/build/353086136).

This keeps the delegation when shadow is enabled and otherwise uses the
default rules with `startSession`, so systems with shadow are unaffected.

ZHF: #584347

cc @nelind3 (author of #526154) @queezle42 (greetd module maintainer)

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me.
Verified locally: `nixosTests.greetd-no-shadow` fails on master with
`PERM_DENIED` and times out as on Hydra, and passes with this change. An
extra local check confirmed alice gets a logind session on seat0 and
`/run/user/1000` exists. The `cosmic`, `cosmic-autologin` and `espanso`
test derivations (greetd with shadow) are identical before and after.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587932
base-commit: 0b9dcd2e9a6d0ce1ddb6c1bc0d31cb9a5e4176e5
