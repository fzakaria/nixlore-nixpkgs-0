From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 03 Aug 2026 11:01:51 +0000
Message-ID: <495515.c5165493195@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-5165493195
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I voiced my concerns about maintenance and how to triage vulns potentially affecting the Chromium codebase that is embedded in this package. For reference in the last 2 months for Chromium [we are at 1100 CVEs](https://blog.google/security/chrome-stronger-with-every-update/). I have no clue how many are potentially meaningful for the sing-box use case but I doubt anyone here can tell that either. Even if upstream is capable of keeping things up to date, I do not think we are going to be able to keep up the pace within nixpkgs.
> 
> We now have a package handling untrusted (and possibly hostile) traffic embedding a non trivial codebase with a solo maintainer listed in nixpkgs. This is not a recipe for success and I do not think we meet the criteria for adding the package listed in https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package.

Viewed through the "potentially meaningful" lens, none of those CVEs are meaningful in naiveproxy's threat model. In sing-box the chromium/cronet part is client-side -- it exists to reproduce a browser's traffic pattern when connecting to the server; the naive inbound does not require cronet. And on the client side the endpoint is configured manually, and naiveproxy is typically self-hosted (you connect to your own server). If someone points their client at a proxy they don't control and it turns out to be hostile, a CVE in some chromium http stream code is the least of their problems: the operator sees the traffic anyway. 

As for the nixpkgs policy on adding "secure" packages... In my view it has never worked and never will. Historically there are far too many programs here that ship as prebuilt binaries, and nobody is going to audit how up2date or secure those binary dependencies are. It's a tradeoff made for the convenience of the broader user base; without packages like that, NixOS would be a lot less pleasant to use.

If someone finds an actually confirmed vulnerability, the answer is to merge an update into nixpkgs promptly, or mark the package insecure. That's usually where things break down: everyone starts tiptoeing around merge rules nobody can actually point to, afraid of violating one as if a public execution follows. And honestly, policies as currently written add more uncertainty and slow things down further. What would actually help is formalizing criteria that take responsibility off the committer when something breaks after a merge. Say, the PR has 2 or more contributor approvals, has been sitting for a week, and it's a leaf package? Then just hit merge and move on -- no blame afterwards.
