From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 17 Mar 2026 09:23:36 +0000
Message-ID: <494583.c4073500538@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4073500538
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph Tentacle checklist:

- [x] in-place upgrade from squid to tentacle
- [x] rbd (tested via: incus container on rbd)
  - not tested: snapshots
- [x] cephfs (tested via: filesystem access, media playback, video games)
  - not tested: snapshots, excessive write load
- [x] radosgw (tested via: hydra writing nix cache to s3, media playback, multi-site replication)
  - if you are using accounts (rather than users) and are using replication, [you may want to revert](https://git.shell.bsocat.net/infra/commit/?h=a1a5b02690d697bfe972f417f0f31eb04aa6cc46) some [upstream changes](https://redirect.github.com/ceph/ceph/pull/59913#issuecomment-4073334045) since that is disabled currently
  - completely unrelated: if anyone has information on whether or not, and how, [role based s3 replication](https://github.com/awsdocs/amazon-s3-developer-guide/blob/master/doc_source/replication-walkthrough1.md) works with radosgw, please ping me
- [x] osd (tested via: cryptsetup osds on hdd and ssd)
  - not tested: the new ec optimization feature, split data/wal/db devices
- [x] mgr (tested via: normal operations, prometheus metrics, dashboard tests)
  - not tested: cephadm (not that cephadm makes sense on NixOS anyway)

If there's anything you'd like to see tested, say something.
Otherwise I'll keep these two clusters running for now and I'll check back in a few days and report on how things are going, but everything looks good for now.
