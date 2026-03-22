From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Sun, 22 Mar 2026 16:18:48 +0000
Message-ID: <496329.c4106534223@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4106534223
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I randomly decided 2 days ago to upgrade my motherboard firmware and I was unable to boot into vanilla 6.19 kernels. The issue is exactly the same as described in this issue.

After _a lot_ of bisecting (took me 2 days!), I landed on torvalds/linux@789a5913b29c2558a4a80b8740a2523f75285507 as the root cause of the issue.

After a bit of searching, I found @Xarianne's [thread](https://discussion.fedoraproject.org/t/kernel-6-19-gives-io-page-fault-error/181925) and [bug report](https://bugzilla.redhat.com/show_bug.cgi?id=2443049) on Fedora. So I tried applying the mentioned patch and it fixed the issue for me.

The patch is [merged](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=0a4d00e2e99a39a5698e4b63c394415dcbb39d90) for 7.0 (it's not in any of the RC yet as it's submitted after `7.0-rc4` has been cut). It's obviously haven't been backported to 6.19.

I'll submit a PR to revert Zen kernel downgrade and add the patch for 6.19 later today.
