From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 12 Mar 2026 14:03:49 +0000
Message-ID: <494583.c4047028658@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4047028658
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this cluster runs fine for the next day or two

FYI: S3 multi-site replication seems to break writing for entire buckets, but that kiiiinda looks like an upstream issue in general. At least for me that's a blocker for now, so my timeline on when I'll be done testing has just been extended indefinitely.

*Edit*: I made an assumption and had to put in some effort to fix the fallout, nothing major.

Bad Assumptions
Okay, the problem was the partial upgrade. While the general *radosgw* setup looks very much like it's "just" a *rados* client, it seems that some sort of semaphore support (see e.g. `radosgw-admin datalog semaphore list`) is in use with Tentacle, and this support requires an OSD module. So effectively upgrading *radosgw* to Tentacle first requires upgrading all OSDs to Tentacle too. Fair enough, [this is in line with the upgrade instructions](https://docs.ceph.com/en/latest/releases/tentacle/), though personally I'd swap step 6 and 7 (since *radosgw* implicitly requires all OSDs to be Tentacle). That there was basically the assumption I had which turned out to be wrong. Which is on me of course.

After cleaning up some broken object versions from the 1.49TiB nix cache bucket everything's running just fine.

The best to come out of all of this (other than me learning more about the *radosgw* internals than I intended to) is that I am reasonably certain that despite these being errors to write to the *datalog*, the problem can be fully resolved by deleting any of the affected object versions, meaning not just that this can be fully resolved by S3 users without admin intervention, but also that Ceph on that front is fairly resilient (which let's all be honest is the primary reason we use Ceph :p).

*Edit 2*: well.… there's also the issue that apparently multi-site replication for account-based S3 setups has been disabled upstream. Not the actual replication mind you, just the configuration of said replication which I wanted to *delete* and *put* for testing purposes, but apparently now I have that issue as well.
It may take a while until I'm done shaving my yaks.
However on a technical level the *rados* and *radosgw* parts work just fine, so if someone else wants to test *rbd* and *cephfs* while I'm fighting other issues, feel free to do so and report back.
