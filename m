From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tengine: drop
Date: Mon, 03 Aug 2026 15:17:54 +0000
Message-ID: <548850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548850
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposing to drop tengine (i kinda fucked up my first PR #548595 so here's a new one :see_no_evil:).

Reasoning:
- The current latest release is at this point over 3 years old and according to their own account they have at least 26 unresolved CVE in the current stable release: https://github.com/alibaba/tengine/issues/2050#issuecomment-5152263604
- This should have been marked as vulnerable quite a while ago but unfortunately noone noticed it until now. It stands to reason that users of this package might also be unaware of the great risk they find themselves in.
- They did publish a Release Candidate of a new version yesterday but since there have been multiple broadly reported nginx vulnerabilities this year and those still aren't addressed by a released stable version it stands to reason that the approach to security doesn't really reflect best practices.
- There seems to be no plan to offer targeted security fixes (we have a stable branch which also needs to be considered).
- Since the package is using the `services.nginx` options it shouldn't be to difficult for users of this package to switch to an alternative.

With all of this in mind to me the responsible thing seems to be to drop it. At least for now. If things improve it's still always possible to re-add it at a later point.

If this is merged i plan on opening a separate PR to mark it as vulnerable on 26.05.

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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548850
base-commit: a0951444458fdb22501e556c8381ff4ff51501dc
