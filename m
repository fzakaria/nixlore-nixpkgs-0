From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Sat, 03 Oct 2026 00:37:54 +0000
Message-ID: <569264.c5963701880@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5963701880
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am kind of lost right now.

@benaryorg Found by LLM in 2 minutes:

* https://github.com/ceph/ceph/pull/69166
* https://github.com/ceph/ceph/pull/67081 (the Arch patch overlaps with this)

> That link-order workaround won't fix the undefined symbol issue since the real problem is rgw_common needing a symbol from rgw_a, not ordering. I'm removing both hunks and applying the upstream source fix from https://github.com/ceph/ceph/pull/69166 instead.

See my branches:

* https://github.com/nh2/nixpkgs/tree/benaryorg-ceph-gcc16-python314
  * You want top commit https://github.com/NixOS/nixpkgs/commit/308734236ae1db2d2a4b85d90d02b2c0c4ad710f for on top of this PR
* Also made a Python 3.12 one: https://github.com/nh2/nixpkgs/tree/benaryorg-ceph-gcc16-python312-nh2fixes

Both branches pass `ceph.tests`.

I also let it review the large vendored Arch patch vs https://github.com/ceph/ceph/pull/67081; it considers them the same but keeping the Arch patch is nicer because it already resolves backport merge conflicts.
