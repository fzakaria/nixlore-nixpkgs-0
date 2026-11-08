From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 20.2.4 -> 21.2.0
Date: Sun, 08 Nov 2026 13:41:15 +0000
Message-ID: <581408.c6722218863@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408#issuecomment-6722218863
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg

> I'm not entirely sure about having the extra ordering (mon -> osd -> everything else), given that Ceph is supposed to be distributed in a way that makes the ordering unnecessary under normal operations (i.e. if other hosts are providing the needed services, potentially after a handoff from the local host).

I think the `# On hosts without local OSDs or mons, these orderings have no effect.` should cover that (because it's only `after`, not `requires` or similar), so that it's only relevant on machines that actually co-locate the `mon` with some other ceph daemons on the same machine.

> running a single-node "cluster"

Also relevant for e.g. a 3-machine cluster though; if one really does 1 (non-OSD) daemon = 1 machine, the minimal HA Ceph cluster with the usual services would really be quite large, e.g. 3 OSD machines + 3 MON machines + 3 MDS machines + 3 MGR machines + 3 RGW machines = 15 machines.
