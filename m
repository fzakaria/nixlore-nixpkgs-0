From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Tue, 19 May 2026 05:02:44 +0000
Message-ID: <521218.c4484570588@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4484570588
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the warm welcome and the thoughtful review, @matthiasbeyer !

Let me work through these starting with the lighter points.

First, on the `blesh_unstable` split: on AUR, [`blesh`] (the tagged
release) and [`blesh-git`] (master) are both maintained by akinomyoga
themself, so the split has direct precedent from upstream and I'd be
happy to follow that shape if you prefer. That said, the AUR setup
predates upstream's explicit nightly recommendation in #566 (April
2025), so it doesn't necessarily reflect upstream's current preference.
And on AUR as of 2026-05-19, `blesh-git` sits at Popularity 0.96
versus `blesh` at 0.001241, so master-tracking is overwhelmingly the
de-facto choice over there anyway. And on nixpkgs specifically, with
bash 5.3 as the default, the tagged release isn't actually usable, so
a stable `blesh` package wouldn't be functional for most users here. I'd
prefer a single package pointing at the nightly, but I'm open to the
split if there's a concrete reason for it.

Next, on backporting just 48c7bbe to v0.4.0-devel3: I tried a plain
`git cherry-pick 48c7bbe` first, but it doesn't apply cleanly. The fix
changes 19 files (+572/-201), so it isn't a small targeted patch, and
multiple files conflict.

To confirm 48c7bbe is the commit that actually fixes things, I rebuilt
the package against `ble-nightly-20240611+afb2907.tar.xz`, the snapshot
from the day 48c7bbe landed on master, and verified that on bash 5.3.9
`ble-attach` followed by keystrokes no longer errors. Pinning the
package to that older nightly is one option, but given upstream
explicitly recommends master/nightly in #566, keeping it on the latest
snapshot (as this PR does) feels more appropriate.

Finally, on the maintainer addition: the underlying concern feels
entirely legitimate to me, especially given the recent supply-chain
incidents and especially toward someone like me who's making their
first OSS contribution. I understand the caution.

That said, upstream has been openly asking for more nixpkgs-side
manpower in akinomyoga/ble.sh#566, so I do think adding a maintainer
at some point is the right direction.

On the discussion you mentioned: I tracked it down to
NixOS/nixpkgs#508528. The core team's takeaway (alyssais, 2026-05-15)
was that the real problem was adding a maintainer without notifying
existing ones.

If the maintainer addition would slow down landing this PR, I'd be
happy to drop it from here. In that case I'd include it in the
follow-up I mentioned. That PR is a structural refactor I'd be
authoring and maintaining afterwards, so adding myself as a
maintainer at that point should be fine from a guideline standpoint,
and you can take whatever time you need to review it properly.

Have a nice trip!

[`blesh`]: https://aur.archlinux.org/packages/blesh
[`blesh-git`]: https://aur.archlinux.org/packages/blesh-git
