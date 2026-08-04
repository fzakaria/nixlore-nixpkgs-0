From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Tue, 04 Aug 2026 14:08:27 +0000
Message-ID: <495515.c5180221487@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-5180221487
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Viewed through the "potentially meaningful" lens, none of those CVEs are meaningful in naiveproxy's threat model. In sing-box the chromium/cronet part is client-side -- it exists to reproduce a browser's traffic pattern when connecting to the server; the naive inbound does not require cronet. And on the client side the endpoint is configured manually, and naiveproxy is typically self-hosted (you connect to your own server). If someone points their client at a proxy they don't control and it turns out to be hostile, a CVE in some chromium http stream code is the least of their problems: the operator sees the traffic anyway.

The tool is used to circumvent restrictions notably put in place by state actors. I have a hard time understanding how "hostile networks" is not part of the threat model when you are going to use it to traverse networks that are actively doing inspection and manipulation of the content.

> As for the nixpkgs policy on adding "secure" packages... In my view it has never worked and never will. Historically there are far too many programs here that ship as prebuilt binaries, and nobody is going to audit how up2date or secure those binary dependencies are. It's a tradeoff made for the convenience of the broader user base; without packages like that, NixOS would be a lot less pleasant to use.

> If someone finds an actually confirmed vulnerability, the answer is to merge an update into nixpkgs promptly, or mark the package insecure. That's usually where things break down: everyone starts tiptoeing around merge rules nobody can actually point to, afraid of violating one as if a public execution follows. And honestly, policies as currently written add more uncertainty and slow things down further. What would actually help is formalizing criteria that take responsibility off the committer when something breaks after a merge. Say, the PR has 2 or more contributor approvals, has been sitting for a week, and it's a leaf package? Then just hit merge and move on -- no blame afterwards.

I am well aware of the trade offs but we have to maintain the package set in a cohesive and as secure as possible shape.
These rules related to sensitive packages have been added based on past experiences, they are here to help on the "as secure as possible" front and try to keep things sustainable with the manpower we have. It's not because we already have issues that is reasonable to keep adding more. Not everything has to go in nixpkgs.

For this specific case: I took a couple of minutes to take a look at recent Chromium CVEs (I absolutely did not do an exhaustive search, they are just too many to do that). CVE-2026-13799 seems to match with something that could be used in our case. That means the package should have been tagged with `knownVulnerabilities` from the start making it unfit for inclusion in nixpkgs.

https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-4275070982: We also have an upstream dev unhappy with us fooling around their package. This is something I can understand. I do not see how this can play nicely for everyone.


Regardless of the naive outbound, the systemd unit would benefit from being hardened

https://github.com/NixOS/nixpkgs/blob/e72e4f299401a3689d4b3d5fc6496b11db7064eb/nixos/modules/services/networking/sing-box.nix#L49-L79
