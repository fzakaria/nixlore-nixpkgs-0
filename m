From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 12:21:12 +0000
Message-ID: <426401.c3113261142@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3113261142
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting some weird compiler segfault

Just making sure; you did not run out of memory while compiling, right?
(with Linux' heuristics for returning NULL from malloc, something I haven't seen in forever but which is possible, that *could* be an explanation, maybe, short of there being a bitflip)

I rebased the PR on *master* and shoved the revert into the branch for testing reasons, and it does work, up to and including passing the NixOS Ceph tests.
In case the branch right now works but the prior fails it may have been something merged into *master* since.

This should build:

```bash
# /nix/store/sm02mhdv1x9sy36n58vr14iy33j69p8v-vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt.drv ⇒ /nix/store/4pmbi228yajfl54614l4qnr57jz5f8w7-vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt
nom build --no-link --print-build-logs --print-out-paths github:benaryorg/nixpkgs/f0ce964ddb3aee98ff7ddd283dc975030f5b279c#ceph.passthru.tests.ceph-single-node-bluestore-dmcrypt
```
