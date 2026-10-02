From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Fri, 02 Oct 2026 08:33:39 +0000
Message-ID: <569006.c5948276342@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5948276342
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream said the first zotero 11 beta will be a few days, but the release will need a few more weeks. I think the best solution for now would to just remove the `insecure` or `knownVulnerabilities` since it's a 3 day old release that is still considered secure.

Long term I think we should:
- always ship our own version of firefox. upstream seems to be dependent on a specific minor version that we currently cannot guarantee in nixpkgs, and it has lead to breaks before.
- add this `zotero-firefox` to `permittedInsecurePackages`, which I think should be fine, since at lease according to zotero their usage of firefox inhibits most security exploits. However I do not know whether we can just add packages there, or need the go-ahead of someone(e.g. the security team?)

(Also I just saw you're the only maintainer, if you want a second pair of eyes, feel free to add me I plan using both zotero and nixos for a while more)
