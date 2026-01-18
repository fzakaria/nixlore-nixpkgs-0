From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/influxdb: rename default config section: cluster -> coordinator; nixos/tests/influxdb: add timeouts to ensure quick fail
Date: Sun, 18 Jan 2026 15:45:05 +0000
Message-ID: <481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Influxdb currently gives the following warning on every start:
```
deprecated config option [cluster] replaced with [coordinator]; [cluster] will not be supported in a future release
```
Fix this by renaming the cluster section accordingly.

Removed the `shard-writer-timeout` setting. It seems to have been a thing in [v0.9](https://archive.docs.influxdata.com/influxdb/v0.9/administration/config/#shard-writer-timeout-5s) but has been missing in the manual from [v1.0](https://archive.docs.influxdata.com/influxdb/v1.0/administration/config/) (like the cluster section as a whole).

The current docs for the coordinator section can be found [here](https://docs.influxdata.com/influxdb/v1/administration/config/#coordinator).

Added an assertion because influxdb won't start if both sections are present. An automatic rename with a warning would be nicer but i think that isn't easily done with a freeform settings option and it probably won't affect that many users (if any) so it's probably acceptable to do it this way.

I've also adjusted the timeout settings of the test because i noticed that the `one.wait_for_unit("influxdb.service")` could take quite a while if influxdb didn't start (in my case due to testing what happens if both sections are present).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481350
base-commit: 218df4029fc491b5786e91a3dd29be99033dd62f
