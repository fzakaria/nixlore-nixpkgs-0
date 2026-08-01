From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl 2.4.6
Date: Sat, 01 Aug 2026 08:55:19 +0000
Message-ID: <544703.c5150719595@nixpkgs.nixlore.dev>
In-Reply-To: <544703@nixpkgs.nixlore.dev>
References: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5150719595
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more investigation to answer the following open questions:

1. How did Hydra ever successfully build SBCL 2.4.6?
2. Why don't we hit this issue trying to build newer versions of SBCL?

### Why we once could build it, but no longer can

From [sbcl_2_4_6's build history]:

- 2026-07-08: [last successful build on `elated-minsky`
](https://hydra.nixos.org/build/336840944)
- 2026-07-21: [first time the build got wedged in ZFS on `elated-minsky`](https://hydra.nixos.org/build/338616849)

The build on 2026-07-08 passed because we did our nix builds in a tmpfs. In ~2026-07-11, [we dropped the tmpfs for our hetzner-ax101r machines] ([`elated-minsky` is a ax101r]), which means nix's `build-dir` changed from a tmpfs to ZFS, exposing us to the ZFS bug.

[sbcl_2_4_6's build history]: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.sbcl_2_4_6.x86_64-linux
[we dropped the tmpfs for our hetzner-ax101r machines]: https://github.com/nixos/infra/commit/b03f5e332d7d296c742b23696a9c371a91c37747
[`elated-minsky` is a ax101r]: https://github.com/NixOS/infra/blob/2f014d5ee33277034a2afa17debcb22503b10725/builders/instances/elated-minsky.nix#L9

### Why can we build newer versions of SBCL?

I bisected SBCL and I know that
<https://github.com/sbcl/sbcl/commit/8868b0d15afe7e2bf5fdadf9d0af949ffd370c6e> (first released in SBCL 2.5.0) is the reason we don't run into this ZFS bug on newer versions of SBCL.
I don't know exactly why this diff avoids the bug. Unfortunately, the commit doesn't apply cleanly on top of SBCL 2.4.6, though.

IMO, the best solution is to just skip the problematic test. I'll send in a PR (edit: https://github.com/NixOS/nixpkgs/pull/548013).
