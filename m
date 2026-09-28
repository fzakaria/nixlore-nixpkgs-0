From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Mon, 28 Sep 2026 12:48:46 +0000
Message-ID: <560576.c5870149490@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576#issuecomment-5870149490
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is a nice idea! I'm not sure if that was a possibility when I initially set up our Ceph in 2019.
> 
> It'd be quite an effort though to test that well for our production setup, so having one machine set up the old way in the NixOS test would help me a lot to ensure that still works.

In part I'm trying to understand how the setup you're working with is operating under the hood.
I could imagine that the `ceph-volume raw` approach is 1:1 compatible with what you're doing right now, which would mean that we could use that for testing (which is a plus in general, in case anyone is using that rather than the LVM variant) and happen to also cover your use-case, regardless of whether or not you end up using it for your setup in the end.
Really the incentive is to move the credential management out of the tests and into the Ceph tooling to avoid having to manually create keyrings.

If there is a difference however then I'll basically use what the tests did prior to my change, though I'm still curious about what the difference really is.

One idea for testing this is to create an OSD the way the tests did previously, then clean up the state directories, and try to use `ceph-volume raw activate` to recreate the state directory. If the state directory is recreated in more or less the same way as it was before, then I think it's safe to assume that the two ways are equivalent.
