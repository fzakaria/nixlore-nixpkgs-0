From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] itch-dl: fix build (allow lxml==6)
Date: Tue, 02 Sep 2025 03:38:32 +0000
Message-ID: <439410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439410
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #439400

~~Replaces "lxml>=5.3.1,<6" with "lxml>=5.3.1" in pyproject.toml~~

lxml 6.0.0 seems to work perfectly fine.
```
$ nix-build -A itch-dl
/nix/store/vskmkybkpz0fy5di0n52api7p0fc4c23-itch-dl-0.6.1

$ result/bin/itch-dl --api-key ... https://penflower-ink.itch.io/fuorimondo
INFO:root:Found 1 URL(s) total.
INFO:root:Will process 1 URL(s) after filtering and deduplication.
INFO:root:Fetching all download keys...
INFO:root:Downloading page 1 (found 0 keys total)
INFO:root:Fetched 3 download keys.
Games:   0%|                                                                                                                                                          | 0/1 [00:00<?, ?game/s]INFO:root:Downloading https://penflower-ink.itch.io/fuorimondo
/uploads/10963876/download: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 57.8M/57.8M [00:01<00:00, 49.4MB/s]
/uploads/10963875/download: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 363k/363k [00:00<00:00, 94.4MB/s]
/uploads/10956154/download: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 2.13M/2.13M [00:00<00:00, 48.4MB/s]
/uploads/10956155/download: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 2.17M/2.17M [00:00<00:00, 77.8MB/s]
https://img.itch.zone/aW1nLzE3MDA1MDc3LmpwZw==/original/qRwQWl.jpg: 100%|██████████████████████████████████████████████████████████████████████████████████| 157k/157k [00:00<00:00, 21.0MB/s]
INFO:root:Finished job https://penflower-ink.itch.io/fuorimondo (Fuorimondo!)                                                                                      | 0/160996 [00:00<?, ?it/s]
Games: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 1/1 [00:02<00:00,  2.35s/game]
Download complete!
```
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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439410
base-commit: 8669c5833ba3655805df2b62ec329092c24ed94e
