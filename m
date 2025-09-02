From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Tue, 02 Sep 2025 03:03:03 +0000
Message-ID: <439314.r3174755990@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#pullrequestreview-3174755990
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is the correct path forward for handling this migration, and am looking forward to Nixpkgs not being embarrassingly behind on this default.

> If workable it might be nice to drop the hardening flag entirely, and handle treewide removal in a followup. Packages that cannot build with pie can explicitly pass `-no-pie` when needed. Most packages already do due to the prevalence of compilers built with `--enable-default-pie` across other distros, however packages that have not been maintained in the past decade may need it passed via `NIX_CFLAGS_COMPILE`. I have ran into zero packages that needed this treatment in a full rebuild of my desktop on this PR, but I'd be surprised if there are none.

We have a few instances of `hardeningDisable = [ "pie" ];` in the tree. Have you tested those? If they’re no longer necessary, it would be good to remove them beforehand. If they are necessary, then we either need to migrate them to another scheme or make the `hardeningDisable` set the appropriate flag to disable it.

I personally support doing things outside of wrappers wherever possible, with a view towards reducing or eliminating their role entirely over time, so I would not mind the `hardeningDisable` flag going away. However, I’ll defer to @risicle on this; there is a reasonable argument for keeping the existing, consistent interface, I think, if it’s not too troublesome to adapt it to pass an explicit flag to disable PIE.
