From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.chipsec: 1.13.17 -> 1.13.19
Date: Fri, 09 Jan 2026 06:54:27 +0000
Message-ID: <469502.c3727464363@nixpkgs.nixlore.dev>
In-Reply-To: <469502@nixpkgs.nixlore.dev>
References: <469502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469502#issuecomment-3727464363
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this `nixpkgs-review` failed just because `linux_5_10` itself was failing to build.

In cases where fixing a failing dependency would fix the package (e.g. `linux_5_10` would fix `linux_5_10.chipsec`), it would be acceptable IMO to merge this PR and tackle fixing that dependency in a followup, since the changes in this PR aren't what's causing the failure.

> (I'm assuming I can't push to r-ryantm's branch directly)?

Yes, unless you have commit permissions, I'm afraid you can't.

> I don't know if the correct workflow to verify that/get this merged should be to make a new PR and rebase it

As such, you could rebase this PR locally on top of the latest master, try compiling `linux_5_10.chipsec` and seeing if it still fails. If you could fix it, we can potentially merge this and make a followup or close this in favor of a new PR. It depends on the situation.

But sometimes, it's probable that things have already been fixed, so running `nixpkgs-review` is a good way to see if the changes are still affecting the target branch in the same way. In the post previous to this, `linux_5_10` seems to have been fixed since this PR was opened and so is its `chipsec` is building.

> Hi @eljamm , you've been super helpful to me with chipsec in the past, and while I don't want to take advantage of that I don't know who else to ask, as the current maintainers for this project don't seem very active :) .

Well, why not become a maintainer for this yourself? for automated package updates, you'd be able to [merge this yourself](https://github.com/NixOS/nixpkgs/blob/cc188203f538791c91d1a0cfb2e6bb8ba5ed4f1e/CONTRIBUTING.md#how-to-merge-pull-requests-yourself) with the merge bot. But in any case, feel free to ping me for review and I'll take a look when/if I have the time.
