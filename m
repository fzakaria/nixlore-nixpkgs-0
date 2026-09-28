From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Mon, 28 Sep 2026 11:16:11 +0000
Message-ID: <560576.c5868775447@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576#issuecomment-5868775447
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. I'll get a manual backport PR up then, given that there were conflicts with the release notes last time I tried ^^"

>     * That we in the future re-add a test that does OSD creation via NOT `ceph-volume`.
>       Because my org's setup does not use `ceph-volume` as it was (still is?) not flexible enough to work on top of our own LUKS encryption.

I bumped my own cluster to Python 3.14 a bit ago, so with this being merged I'll be able to open a fresh PR for things like that, and I'll see if I can include that soon-ish.
Given that we have 3 OSDs we can just make the third one created without *ceph-volume*, that'd work.
However, before I do so, wouldn't the `ceph-volume raw` set of commands work for you there?
If you set up LUKS manually and then run `ceph-volume raw prepare` on that block device, shouldn't you get pretty much the same results? (using `ceph-volume raw activate` to generate the working directory for the OSD then)
