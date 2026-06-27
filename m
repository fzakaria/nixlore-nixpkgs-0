From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Sat, 27 Jun 2026 09:09:23 +0000
Message-ID: <535702.c4816299650@nixpkgs.nixlore.dev>
In-Reply-To: <535702@nixpkgs.nixlore.dev>
References: <535702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702#issuecomment-4816299650
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm out and about, so unavailable to properly review today.

I did look into it a _bit_ more, and for the NixOS manual we only build it on "primary" dev branches[^1] (and staging-nixos). Other staging branches where we'd likely hit unrelated rebuilds __do not__ build the manual:
https://github.com/NixOS/nixpkgs/blob/bcf8b1bf9456fbf971f9192cb156ad8ae054b439/.github/workflows/build.yml#L84-L90

We don't do that branch filtering for the Nixpkgs manual currently, because we're using pinned packages. It we stop using pinned packages, we'll need similar branch filtering here:
https://github.com/NixOS/nixpkgs/blob/bcf8b1bf9456fbf971f9192cb156ad8ae054b439/.github/workflows/build.yml#L92-L94

At that point it's probably simpler to use the current tree's packages for all docs inputs, instead of overlaying some onto the pinned packages.

[^1]: https://github.com/NixOS/nixpkgs/tree/master/ci#branch-classification
