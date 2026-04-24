From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 00:27:12 +0000
Message-ID: <512912.c4309547918@nixpkgs.nixlore.dev>
In-Reply-To: <512912@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#issuecomment-4309547918
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests are pretty much a port of the base ceph-single-node test

Please don't base any tests on *ceph-single-node*.
That test uses *filestore* under the hood, and [filestore has been deprecated since *reef*](https://docs.ceph.com/en/reef/rados/configuration/storage-devices/#filestore) (initial realease 2023-08-07).
Any further tests should build on bluestore, especially if the tests aim on integrating the upstream systemd unit files.

A much better idea would be to take the existing [*ceph-single-node-bluestore-dmcrypt* test](https://github.com/josh/nixpkgs/blob/a9ad9149c4f047935c35bbbebfd831d1c7db2698/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix) and see if it's possible to handle all of the [special dmcrypt related settings](https://github.com/josh/nixpkgs/blob/a9ad9149c4f047935c35bbbebfd831d1c7db2698/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix#L116-L144) by switching to the upstream systemd units.
That would not only add tests for the upstream units, but it would also pave the way to eventually migrate over to those upstream unit files.
Given how the ceph units are somewhat interlocking (with the requirement to properly *prepare* the OSD before it can start) the bluestore setup is more fickle, but would also allow us to offload [a lot of complexity in the current module](https://github.com/josh/nixpkgs/blob/a9ad9149c4f047935c35bbbebfd831d1c7db2698/nixos/modules/services/network-filesystems/ceph.nix#L24-L99) and actually support state of the art configurations (such as bluestore with dmcrypt).
It would also bring NixOS in line with most other distros in how the units work.

I really like the idea of using the upstream service configuration, however we should try to apply those to what has been the recommended default since 2017.
Personal opinion here: if we can get bluestore to work out of the box with the upstream units, that would be enough reason to only actively[^active] support bluestore in NixOS and unify all the tests to only test bluestore (and maybe [Crimson](https://docs.ceph.com/en/latest/crimson/crimson/#crimson-doc) with various different configurations.

[^active]: If things happened to work for filestore too, that's good, but not what we should aim for IMHO.
