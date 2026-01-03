From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sat, 03 Jan 2026 15:27:31 +0000
Message-ID: <428369.c3707131938@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3707131938
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I have already sunk a lot more time into this PR than I ever intended...

I too just wanted to get the profiler running for not only Bevy, but also Monado. I think we both now know more about CPM than we ever cared to know. I needed 0.13 for the latest bevy release and wouldn't have attempted #476455 without the work here, since I was able to pretty quickly get 0.13 by just updating the dependency list. So thank you very much for this PR!

> I believe if we really want to update tracy _quick_ then this PR is in a mergeable state (if wanted i can rebase it and don't expect any major breakage), but given that it has already been going on since July i think that the better way would be to just wait a little while longer for #476455 and simply discontinue and close this PR.

Regarding the state of #476455 - I'm not sure yet how long that will take to ship as there are a few things to refactor, supercell-wx integration needs to get worked out, 0.13 rendering on Mac needs fixed, and there will probably be some discussion on other nice to haves.

Newest bevy (0.17.3) needs tracy 0.13 but that's relatively recent (Nov), whereas it has needed 0.12 since April.

So if #476455 is going to take a bit and we do want to get tracy 0.12.2 out quicker to finally resolve #417177, I could port just the CPM handling over to this PR but keep everything else the same. That'd fix the darwin build issue, not introduce the new breakages I caused with the package split, and also keep what is actually built for 0.12.2 precisely matching what has already been tested over the several months this has been open.

That'd also let us drop 0.11.1 from the other PR which would simplify that since there would be only the single package management approach and the only patch needed in that PR could be removed as it is specific to 0.11.1.
