From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Tue, 25 Aug 2026 07:22:17 +0000
Message-ID: <554686.c5406930446@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5406930446
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick FYI, after having recovered from all the credential rotating [I'm currently working on fixing the tests](https://github.com/benaryorg/nixpkgs/tree/ceph-20.2.4-fixes), and also improving them, hopefully.
Primarily that means:

- switching to `ceph-volume lvm` for OSD creation
- using the CephFS volumes and the `ceph fs authorize` subcommands for credentials
- ironing out some parts that our tests apparently skipped over by accident (the crashes being so fast that the OSDs are never marked down)
- switching to *aes256k* by pulling in a current kernel
- dropping the deprecated tests in favour of *multi-node-ceph-cluster-bluestore-cephfs*

I'm not going to touch the *single* test much, but I am introducing a few things into the *multi* test.
