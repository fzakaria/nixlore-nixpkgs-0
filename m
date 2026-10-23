From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/opensearch: fix JNA temporary directory
Date: Fri, 23 Oct 2026 10:17:13 +0000
Message-ID: <577747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577747
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default OpenSearch service can fail to load JNA on systemd 262 because its cache is on a `noexec` state mount. OpenSearch still serves HTTP, but logs `failed to map segment from shared object` and `cannot install system call filter because JNA is not available`.

[JNA 5.16.0 selects a cache directory before `java.io.tmpdir` on Linux](https://github.com/java-native-access/jna/blob/7452f87912eedec1f263aa04a44a2638bac63d0b/src/com/sun/jna/Native.java#L1317-L1358), while the [NixOS module only passes user-supplied Java options](https://github.com/NixOS/nixpkgs/blob/8deb978265ac2adfad0e5bc606468dd89c3833fd/nixos/modules/services/search/opensearch.nix#L179-L183). Related reports: [systemd state-directory execution restrictions](https://github.com/systemd/systemd/issues/36296) and [Graylog's JNA temporary-directory fix](https://github.com/Graylog2/graylog2-server/pull/21298).

Set `-Djna.tmpdir=/tmp` and enable `PrivateTmp`, including for custom users. Keep user Java options after this option so users can override it. Preserve `DynamicUser` and the state-directory protections.

The tests now require [OpenSearch's own filter-installation success message](https://github.com/opensearch-project/OpenSearch/blob/bbc94f0bdc3a759011e6529ecfe52840856f91a3/server/src/main/java/org/opensearch/bootstrap/SystemCallFilter.java#L433-L463), so HTTP availability alone cannot hide a JNA failure.

Validated on x86_64-linux with OpenSearch 3.5.0 and systemd 262:

- Both NixOS VM tests pass, including HTTP requests and the filter-installation assertion.
- Before the fix, HTTP succeeds while JNA is unavailable and the new assertion fails.
- `nixfmt --check` passes.
```sh
nix-build -A nixosTests.opensearch.opensearch \
  -A nixosTests.opensearch.opensearchCustomPathAndUser
```
Codex (gpt-6.1-sol) assisted with the implementation, tests, and this PR description.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577747
base-commit: 0fa5502af439ef9d57067ff76294d1df87687756
