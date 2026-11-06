From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: enable structuredAttrs for some dependencies
Date: Fri, 06 Nov 2026 15:10:23 +0000
Message-ID: <583105.c6688100405@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105#issuecomment-6688100405
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: this PR is part of me "already working on getting a treewide variant of this merged to staging anyway"

Both of the other PRs have an (unwritten) acceptance criterion that all their rebuilds produce identical (content-addressed) output to prevent silent breakage. As part of that I open a bunch of PRs to fix everything where this isn't the case, either by changing why it doesn't (e.g., changed inputs, broken flags) or by enabling it on them directly or both so that it evals identically.

For chromium this is relevant in two ways:
1. chromium itself doesn't produce identical output because of the changed inputs, so I would have opened this PR anyway
2. I don't want to rebuild a bunch of chromiums and derivatives (I already have a couple of times) whenever I rebase onto other changes that would also change them, so I want it to evaluate to the same derivation with or without go or rust structuredAttrs by default.

Anyway, this is not urgent, it just has to happen before either of them merges because of (1), which is still some time out (rust much farther than go) and I would like to see it land without undue delay because of (2). I have it stacked in my comparison branch anyway and already built the relevant versions so I'm good for now, though.
If you want to bundle this with your other changes and/or the next update instead, feel free. Alternatively, I could target this to staging instead to prevent the otherwise unnecessary rebuild cost.
