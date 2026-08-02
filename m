From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 02 Aug 2026 22:42:45 +0000
Message-ID: <495515.c5160696252@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-5160696252
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LeSuisse simply voiced his concerns about potential vulnerabilities, which is fair enough, but why does that make it a blocker? There are hundreds of potentially vulnerable programs in nixpkgs with questionable maintenance cycles, far worse than sing-box. Besides, sing-box is a niche leaf package, it's not like we're changing stdenv here.

I voiced my concerns about maintenance and how to triage vulns potentially affecting the Chromium codebase that is embedded in this package. For reference in the last 2 months for Chromium [we are at 1100 CVEs](https://blog.google/security/chrome-stronger-with-every-update/). I have no clue how many are potentially meaningful for the sing-box use case but I doubt anyone here can tell that either.  
Even if upstream is capable of keeping things up to date, I do not think we are going to be able to keep up the pace within nixpkgs.

We now have a package handling untrusted (and possibly hostile) traffic embedding a non trivial codebase with a solo maintainer listed in nixpkgs. This is not a recipe for success and I do not think we meet the criteria for adding the package listed in https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package.
