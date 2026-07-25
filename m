From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.locust: 2.43.1 -> 2.46.2, python3Packages.locust-cloud: relax gevent dependency
Date: Sat, 25 Jul 2026 03:56:43 +0000
Message-ID: <545481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545481
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Fix `locust-cloud` and `locust` builds
Both of these packages are failing on [Hydra](https://hydra.nixos.org/eval/1827408?filter=locust&compare=1827395&full=).

#### Relax `locust-cloud` dependcy on `gevent`
`locust` depends on `locust-cloud` and it depends on `gevent` requiring its version to be <26.0.0.
In `nixpkgs`, the dependency was [bumped](https://github.com/NixOS/nixpkgs/commit/870f81ae6dc708091b422fe77a42978a0f74d5c2) to `26.5.0`, [changelog](https://docs.gevent.org/changelog.html).
Thus, relax the dependency to re-enable the build.

#### Bump `locust` from 2.43.1 -> 2.46.2
This version bump incorporates an upstream change that removes the restriction on the `gevent` version to be <26.0.0.
##### Release Notes
https://github.com/locustio/locust/releases/tag/2.46.2
https://github.com/locustio/locust/releases/tag/2.46.1
https://github.com/locustio/locust/releases/tag/2.46.0
https://github.com/locustio/locust/releases/tag/2.45.0
https://github.com/locustio/locust/releases/tag/2.44.4
https://github.com/locustio/locust/releases/tag/2.44.3
https://github.com/locustio/locust/releases/tag/2.44.2
https://github.com/locustio/locust/releases/tag/2.44.1
https://github.com/locustio/locust/releases/tag/2.44.0
https://github.com/locustio/locust/releases/tag/2.43.4
https://github.com/locustio/locust/releases/tag/2.43.3
https://github.com/locustio/locust/releases/tag/2.43.2

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545481
base-commit: 461ce04b99cabe20ce41491a84944268aca95f7a
