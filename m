From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 23 Jul 2025 23:58:50 +0000
Message-ID: <426401.c3111515366@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111515366
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.… #406663 looks very suspicious, and upon further checking:

```text
ceph #  stderr: 2025-07-23T23:50:10.843+0000 7f1201fed040 -1 load failed dlopen(): "/nix/store/a6p38pi0qvx90k2pcjrarlph15671law-ceph-19.2.2-lib/lib/ceph/compressor/libceph_snappy.so: undefined symbol: _ZTIN6snappy6SourceE" or "/nix/store/a6p38pi0qvx90k2pcjrarlph15671law-ceph-19.2.2-lib/lib/ceph/libceph_snappy.so: cao"
ceph #  stderr: 2025-07-23T23:50:10.843+0000 7f1201fed040 -1 create cannot load compressor of type snappy
ceph #  stderr: 2025-07-23T23:50:10.843+0000 7f1201fed040 -1 bluestore(/var/lib/ceph/osd/ceph-1/) _set_compression unable to initialize snappy compressor
ceph #  stderr: 2025-07-23T23:50:12.115+0000 7f1201fed040 -1 load failed dlopen(): "/nix/store/a6p38pi0qvx90k2pcjrarlph15671law-ceph-19.2.2-lib/lib/ceph/compressor/libceph_snappy.so: undefined symbol: _ZTIN6snappy6SourceE" or "/nix/store/a6p38pi0qvx90k2pcjrarlph15671law-ceph-19.2.2-lib/lib/ceph/libceph_snappy.so: cao"
ceph #  stderr: 2025-07-23T23:50:12.115+0000 7f1201fed040 -1 create cannot load compressor of type snappy
ceph #  stderr: 2025-07-23T23:50:12.115+0000 7f1201fed040 -1 bluestore(/var/lib/ceph/osd/ceph-1/) _set_compression unable to initialize snappy compressor
```

With all the "normal" stderr output I completely missed that.
Currently running another test with the PR reverted.
