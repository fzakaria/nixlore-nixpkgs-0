From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 21:49:23 +0000
Message-ID: <478737.c4061480695@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#issuecomment-4061480695
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I assume this explains your suggested very large `example` value:
> 
> Exactly. The point is: I, as "me, personally", don't want to deal with having to stretch backup jobs manually over the day. That's why, I'd like to just plug in a large random offset and hope for the best. As this offset is only determined once (and my backups take max 2mins), it is stable.

As previously implied, this does not generally work even when the initial `RandomizedOffset` workload distribution is fine because the `borg create` execution time is not static. For example, my daily `borg create` tracking `$HOME` regularly fluctuates between 5--40 minutes of execution time and takes drastically longer when creating large files.

> Note that I explicitly, deliberately chose to _not_ use `RandomizedDelaySec`, because that one is a) calculated each time and b) is not stable relative to machine reboots. `RandomizedOffset` calculates the offset once and keeps it stable, which is why the aforementioned reliance on RNJesus is fine: If it works today, it'll work tomorrow because the offsets don't change.

I deliberately chose `RandomizedDelaySec` over `RandomizedOffset` to discourage fragile scheduling by making `RandomizedDelaySec` eventually fail in order to catch an architectural flaw.

I am against upstreaming such a fragile option. My https://github.com/NixOS/nixpkgs/pull/494875 PR is purely justified by distributing the CPU and IO workload regardless of repository locking failures.
