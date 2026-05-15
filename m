From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 15 May 2026 02:03:33 +0000
Message-ID: <428084.c4456246902@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4456246902
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone that has processes concerns should lay out a _positive_ vision

I think this was pretty clear: implement the NixOS service as a priority and the modular service can be a secondary impl. The modular service can't become load-bearing before we even have a proper design.



> Modular services is a within-Nixpkgs experiment. No externally written modular services are promised anything.

Which makes no sense because the only init system fleshed out in this repo is systemd. We have packages for `runit`, `finit`, `sysvinit`, ... and no way for those packages to actually consume said services - so any impl automatically gets shoved out-of-tree.

This along with the "lowest common denominator" problem as explained upthread is why modular services is exactly like Flakes - it's getting shoved through and advertised everywhere before any design is even forthcoming.
