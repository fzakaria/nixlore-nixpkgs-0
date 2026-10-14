From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Wed, 14 Oct 2026 13:07:34 +0000
Message-ID: <565820.r5517523008@nixpkgs.nixlore.dev>
In-Reply-To: <565820@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#pullrequestreview-5517523008
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's actually an interesting conundrum to try to figure out the best logical way or presenting this information, because the logic isn't nice and linear.

To me, the reasoning is:

1. Question: what does legacy mean here, does it imply old/outdated? Answer: it's meant to indicate "original"
2. Question: ok, but why is it separate, with output from one omitted? Answer: two reasons
  i. structure, ergonomics: flakes have flat `packages` while Nixpkgs is tree — therefore separate. But it could still be rendered, except …
  ii. performance: number of packages in Nixpkgs *and* the nature of the tree structure would slow down / hang CLI — therefore separate, *and* omitted

Since 2ii applies to both the reason for separation and for omitting the output, the reasoning could be turned on its head, introducing reasons first.

- Nixpkgs is large, therefore we want to omit its output (separately).
- Nixpkgs has a different structure, therefore they are separate.
- This structure is also inherently slower, making it a natural point of separation.
- This solves both the ergonomics and performance at the same time.
- QED or whatever

I think this way around is more natural anyway, because the approach isn't trying to justify a conclusion by working backwards towards the reason.
