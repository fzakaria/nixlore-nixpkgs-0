From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ceph: dashboard integration tests
Date: Wed, 18 Mar 2026 03:13:01 +0000
Message-ID: <500909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500909
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey nixpkgs ceph team, I wanted to see if I could help contribute to the ceph 20 upgrade effort. I know there were some concerns about keeping ceph-mgr modules like dashboard working through the python incompatible changes. The current integration test suite doesn't exercise code like the dashboard so I thought adding some additional coverage there could be helpful.

The ceph dashboard ui itself is built on top of the [ceph resful api](https://docs.ceph.com/en/squid/mgr/ceph_api/) (which is different than the now deprecated [restful module](https://docs.ceph.com/en/squid/mgr/restful/)). So hitting it makes for a good way to see if the dashboard components are all working correctly. I did actually uncover a bug where ceph-mgr expects radosgw-admin in its path. I have a quick fix to ensure ceph bin is in the systemd unit path, but I feel like this would be better patched in a ceph-mgr wrapper maybe. It seems like there are similar issues in #494583 needing a wrapper for python3 discovery.

This branch merge base is currently before the major python changes so I can confirm these pass on 19.x, pre-20.x changes.

I'm not sure when it makes sense for this change to be ready. Maybe after #494583 is sorted out?

CC @benaryorg @nh2 @James-1701 @limwa

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/500909
base-commit: 5492cae0dc978bff5e6866aee84168343be12eae
