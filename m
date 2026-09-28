From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [Backport release-26.05] ceph: 20.2.3 -> 20.2.4 - #560576
Date: Mon, 28 Sep 2026 11:40:27 +0000
Message-ID: <567843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567843
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of #560576 minus the release notes.
I did not find an example of release notes being added to an old changelog after the full release, so for now I simply dropped the commit (23fb8b42d467) entirely.
I do think it would be useful to have *somewhere* but I'm not sure where to put it, and guidance would be appreciated.

Besides this there was a conflict in regards to the removed tests, although that was easy to resolve given they've been removed.
```bash
git cherry-pick -x d611102d5d22b20f2695d33ab5ee2753f2ad21ee 2888c1ab837dcc3cd35a4054772ea3c4f5b559f1 edf461ab8b21f044141b4c62d0519e3ac3e73e0d 0fdef1d59a9518a98f4cc59805509d70d2aaa959 593dd64de28040026978c8d149eea5205f6b9889 635b6734966ad2b2f9f9f9ba84380ae4f336c628 08eff661f245e0b315bc338e2e236cfe8864c3e0
```
This version ±unrelated patches has been running on my infra for a while, so it should be pretty safe to backport.

- Fixes #560235

## Things done

- Built on platform:
  - [x] [x86_64-linux](https://hydra.cloud.bsocat.net/eval/1509433)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567843
base-commit: 2ff6cc49b418effbd4120b37dd9d83d7daee78c0
