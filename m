From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: drop
Date: Wed, 27 Aug 2025 20:59:27 +0000
Message-ID: <437435.c3229725866@nixpkgs.nixlore.dev>
In-Reply-To: <437435@nixpkgs.nixlore.dev>
References: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435#issuecomment-3229725866
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has been failing to build for 5 months.

A fixed build has been provided within 24 hours of the maintainer being notified of the build failure.

> It doesn't seem to be useful on its own, but only in conjunction with other packages, which are not in Nixpkgs.
>

It contains tools that are useful for building software developed at Google, especially around Chromium. Google software does get packaged in `nixpkgs`, making also `luci-go` potentially useful for these efforts.

> From [#437082 (comment)](https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3225997429):
> 
> > Regarding `luci-go`, it's a dependency for more chromium-related packages I planned to contribute, but I worked on that effort on an older checkout.
>
> There's an alternative PR to update it to unbreak the build in #437389. I suggest to drop it instead with the option to add it again, when any other package makes use of it.
>

Keeping it in `nixpkgs` has the advantage that the build breaking can be noticed and fixed earlier, so even upcoming downstream users that already work on an older checkout are easier to port to git `master`.

Furthermore, it may already be useful for those concerned in supply chain security. For example, the package provides `cipd`, which seems to be used as a binary blob in `nixpkgs`, probably due to a perceived lack of an alternative in `nixpkgs`.
 
> Note: It also has quite long build times, it took **14 minutes** for me to actually hit the test failure. Even if successful, this build is currently a waste of resources, if unused.
>

Slightly OT, but is there a process for donating build capacities?

Anyway, if the package is perceived as being too big, a less destructive alternative might be to identify parts which are not useful for packaging outside of Google, and trim down the package a bit.

In conclusion, I propose not to drop the package. As someone who repeatedly worked on getting software to run without resorting to binary blobs using `nixpkgs`, I have always been happy if I saw that some of the tools I need are already in place. Maybe it needs a better description to find more users, though.
