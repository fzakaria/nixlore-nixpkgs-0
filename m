From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests: set proper derivation names for various tests
Date: Tue, 14 Oct 2025 18:01:23 +0000
Message-ID: <452014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452014
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building multiple tests at once, it can be hard to differentiate between the variations when they only differ by hash. This PR fixes up a bunch of parameterized tests to have unique derivation names.

There is also a fix for `hadoop.hbase` to actually test the provided package, ping @illustris

**Affected tests:**

- akkoma
- akkoma-confined
- avahi
- avahi-with-resolved
- bird2.twoNodeOSPF
- bird3.twoNodeOSPF
- clickhouse-lts.base
- clickhouse-lts.kafka
- clickhouse-lts.keeper
- clickhouse-lts.s3
- clickhouse.base
- clickhouse.kafka
- clickhouse.keeper
- clickhouse.s3
- discourse
- discourseAllPlugins
- forgejo-lts.mysql
- forgejo-lts.postgres
- forgejo-lts.sqlite3
- forgejo.mysql
- forgejo.postgres
- forgejo.sqlite3
- fsck
- fsck-systemd-stage-1
- garage_1.basic
- garage_1.with-3node-replication
- garage_2.basic
- garage_2.with-3node-replication
- hadoop.all
- hadoop.hbase
- hadoop.hdfs
- hadoop.yarn
- hadoop2.all
- hadoop2.hbase
- hadoop2.hdfs
- hadoop2.yarn
- hadoop_3_3.all
- hadoop_3_3.hbase
- hadoop_3_3.hdfs
- hadoop_3_3.yarn
- hbase2
- hbase3
- hbase_2_4
- hbase_2_5
- hibernate
- hibernate-systemd-stage-1

<s>

- incus-lts.all
- incus-lts.appArmor
- incus-lts.container
- incus-lts.lvm
- incus-lts.openvswitch
- incus-lts.ui
- incus-lts.virtual-machine
- incus-lts.zfs
- incus.all
- incus.appArmor
- incus.container
- incus.lvm
- incus.openvswitch
- incus.ui
- incus.virtual-machine
- incus.zfs

</s>

- mongodb
- mongodb-ce
- ncps
- ncps-custom-cache-datapath
- nfs3.simple
- nfs4.simple
- nixos-rebuild-install-bootloader
- nixos-rebuild-install-bootloader-ng
- nixos-rebuild-specialisations
- nixos-rebuild-specialisations-ng
- nixos-rebuild-target-host
- nixos-rebuild-target-host-ng
- odoo
- odoo16
- odoo17
- printing-service
- printing-service-notcp
- printing-socket
- printing-socket-notcp
- qgis
- qgis-ltr
- transmission_3
- transmission_4
- varnish60
- varnish77

I ran this command to ensure everything evals correctly:
```console
NIXPKGS_ALLOW_UNFREE=1 nix derivation show .#nixosTests.akkoma .#nixosTests.akkoma-confined .#nixosTests.bird2.twoNodeOSPF .#nixosTests.bird3.twoNodeOSPF .#nixosTests.mongodb .#nixosTests.mongodb-ce .#nixosTests.ncps .#nixosTests.ncps-custom-cache-datapath .#nixosTests.printing-service .#nixosTests.printing-service-notcp .#nixosTests.printing-socket .#nixosTests.printing-socket-notcp .#nixosTests.avahi .#nixosTests.avahi-with-resolved .#nixosTests.clickhouse.base .#nixosTests.clickhouse.kafka .#nixosTests.clickhouse.keeper .#nixosTests.clickhouse.s3 .#nixosTests.clickhouse-lts.base .#nixosTests.clickhouse-lts.kafka .#nixosTests.clickhouse-lts.keeper .#nixosTests.clickhouse-lts.s3 .#nixosTests.discourse .#nixosTests.discourseAllPlugins .#nixosTests.forgejo.mysql .#nixosTests.forgejo.postgres .#nixosTests.forgejo.sqlite3 .#nixosTests.forgejo-lts.mysql .#nixosTests.forgejo-lts.postgres .#nixosTests.forgejo-lts.sqlite3 .#nixosTests.fsck .#nixosTests.fsck-systemd-stage-1 .#nixosTests.garage_1.basic .#nixosTests.garage_1.with-3node-replication .#nixosTests.garage_2.basic .#nixosTests.garage_2.with-3node-replication .#nixosTests.hadoop.all .#nixosTests.hadoop.hdfs .#nixosTests.hadoop.yarn .#nixosTests.hadoop.hbase .#nixosTests.hadoop2.all .#nixosTests.hadoop2.hdfs .#nixosTests.hadoop2.yarn .#nixosTests.hadoop2.hbase .#nixosTests.hadoop_3_3.all .#nixosTests.hadoop_3_3.hdfs .#nixosTests.hadoop_3_3.yarn .#nixosTests.hadoop_3_3.hbase .#nixosTests.hbase2 .#nixosTests.hbase3 .#nixosTests.hbase_2_4 .#nixosTests.hbase_2_5 .#nixosTests.hibernate .#nixosTests.hibernate-systemd-stage-1 .#nixosTests.nfs3.simple .#nixosTests.nfs4.simple .#nixosTests.nixos-rebuild-install-bootloader .#nixosTests.nixos-rebuild-install-bootloader-ng .#nixosTests.nixos-rebuild-specialisations .#nixosTests.nixos-rebuild-specialisations-ng .#nixosTests.nixos-rebuild-target-host .#nixosTests.nixos-rebuild-target-host-ng .#nixosTests.odoo .#nixosTests.odoo16 .#nixosTests.odoo17 .#nixosTests.qgis .#nixosTests.qgis-ltr .#nixosTests.transmission_3 .#nixosTests.transmission_4 .#nixosTests.varnish60 .#nixosTests.varnish77 --impure
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/452014
base-commit: ff24c6076613ca99b41b3d7fb33daa6f30aefc9d
