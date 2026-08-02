From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: mark as vulnerable due to insufficient nixpkgs maintainer attention
Date: Sun, 02 Aug 2026 19:33:06 +0000
Message-ID: <548528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548528
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that currently angie doesn't recveive the attention within nixpkgs it actually should get if there are active users.

The only currently listed maintainer @Izorkin has has done some review work of angie in the not to distant past but it doesn't seem to be enough. I fully sympathize with not always having time for everything. So definitly no blame here. My intention with this PR is simply to protect the users of this package.

For example the latest (bot based) version bump was opened about 3 weeks ago. Since then another version was tagged which addreesses three CVEs:

- #542017

Also in the past backports to the stable branch haven't really happened until i looked into it (but i'm actually not a user of that package so that isn't sustainable):

- #526997

Given that it's an nginx fork and recent experiences with nginx vulnerabilities it kinda does seem irresponsible to offer an unpatched nginx fork without a warning to it's users.

So my proposal would be to add a `knownVulnerabilities` entry to it. If there is active maintainer interest and for example an additional maintainer keeping an eye on it this can easily be removed again.
Otherwise the value proposition of an under maintained nginx fork within nixpkgs doesn't seem justified to me given the human (and monetary) costs attached to every single package.

I hope my reasoning for opening this PR is understandable.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548528
base-commit: f85c97e91faec21c7bf4732c4731e5a7b743a8f8
