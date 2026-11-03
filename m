From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 10:32:38 +0000
Message-ID: <581583.c6601257944@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6601257944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am one of the committers who mainly test on `x86_64-linux` before merging, so I am part of that uphill battle you're both fighting. I think you both do stellar work!

> Checking Hydra summaries for broken builds (especially impactful ones) is something I and others do year-round. Marking a package as broken removes it from that tracking so we don't get the signal to investigate it. (And "broken" has been, to date, used sparingly.)

Part of each nixos release/zhf cycle technically (but not always in pratice) involves marking the remaining broken packages as broken to save on hydra compute.
It's lovely that you use hydra failures to find and track broken packages. 
The fact that we don't keep an easily accessible index that list all `meta.broken` packages is in my view a tooling failure: `meta.broken` should be a warning light, not a grave yard.[^foo][^bar]

[^foo]: simply listing all attributes in `packages.json` that are marked broken on darwin should be easy to do using gh pages :thinking:

[^bar]: perhaps the upcoming https://maintainermode.org by Jonas could include such an index? :thinking: 

@iedame's work in finding and marking long-broken darwin packages has IMO been very sound. In his earlier PRs i densely confirmed his findings against hydra (where the sandbox is disabled), later on I tended towards spot checking. Some packages never built on darwin on hydra, others seem to have broken after some bump or dependency change, but then left in a broken state for a long while.
