From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Fri, 22 May 2026 18:24:59 +0000
Message-ID: <497402.c4521688021@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4521688021
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really think the people who need to approve are users of the function, it looks good at a glance and I can't come up with any valid criticism, all that really remains is to verify that it doesn't break any existing usage.

The tests _should_ catch any regressions.

I'm not finding a ton of users on GitHub, but the one user not clearly using this for warez has a [workaround](https://github.com/greg-hellings/nixos-config/blob/d97fb37f0e129e0ae341e6e42eedf6557db4857d/pkgs/zim.nix#L20) for this bug. However, note: this fix and the workaround shouldn't interfere.

> @Stebalien IMO, it is a bit of a problem building on two fetchtorrent backends, and having differing behavior for them. It's possible that aria2 would be better than both rqbit and transmission, and that it would support all the use-cases. If possible I would support standardizing on a single backend. It's regrettable that we have to work with two different clients to get the behaviour/reliability that we seek.

That's more effort than I'm willing to put into this at the moment. I also expect that'll drag this on _much_ longer than simply trying to fix this bug.
