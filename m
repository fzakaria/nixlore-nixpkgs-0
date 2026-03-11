From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 18:01:13 +0000
Message-ID: <494583.c4041078109@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4041078109
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that just now OfBorg returned an error for aarch64-linux (https://logs.ofborg.org/?key=nixos/nixpkgs.494583&attempt_id=50f3b5af-ca8a-40f7-9e98-22620f92931d).

> I was under the impression that Ceph had fixed this. Is the fix specific to `x86_64-linux`?

The [patches pulled by by this PR](https://github.com/benaryorg/nixpkgs/blob/c4800691c6b6daaae5b7a40635a96e6e79cbe938/pkgs/by-name/ce/ceph/src.nix#L25-L30) should fix the specific error, *however* the code in question (the certificate handling for the *cephadm* module for *mgr*) doesn't seem to use any of those facilities for certificates.
This is not specific to *aarch64* though [as the *x86_64-linux* tests emit the same error](https://logs.ofborg.org/?attempt_id=b79a3c5d-3a0b-483b-9d57-89d0142cbe3a&key=nixos%2Fnixpkgs.494583) about the *cephadm* module.

One thing to note here is that the *cephadm* module on NixOS doesn't really make much sense since the read-only paths for the systemd configs make it virtually impossible to run it anyway.
The other thing to note is that the tests, despite the same error, pass on *x86_64* and fail on *aarch64*.
We've had issues like this before (*aarch64* tests for Ceph fail every once in a while on hydra.nixos.org), and last time I tried to investigate this I ran into a bunch of issues, mostly that the *aarch64* code seems to run slower and eats more memory (i.e. is less optimized), see for instance #334192 (which didn't pan out).
As far as I know the tests for *aarch64* just run into timeouts waiting for the mgr to be up and running.

Yes, I know, it's not pretty.
I also can't even say for sure that this is the reason.
Looking at [the build history of the *aarch64* tests on *h.n.o*](https://hydra.nixos.org/job/nixos/unstable/nixos.tests.ceph-single-node-bluestore-dmcrypt.aarch64-linux/all?page=1) I can't even see any recent failures like this.
My best guess here is that ofborg runs on slightly slower hardware or hardware without native *aarch64* KVM acceleration, but that's just a wild guess.

Looking at [ofborg's report for #429445](https://logs.ofborg.org/?attempt_id=9122d534-b951-45b7-84e8-85f728f4aee9&key=nixos%2Fnixpkgs.429445), [the 19.2.3 update](https://github.com/NixOS/nixpkgs/pull/429445), I can see *aarch64* failures too.
