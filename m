From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Sat, 29 Aug 2026 00:12:56 +0000
Message-ID: <556984.r5055967601@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#pullrequestreview-5055967601
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unsure about this. Mutli-layered extendMkDerivation is uncommon in-tree. If you take a look at the eval stats, they primarily get worse, and I expect the only improvements to be from the initial few commits.

If we instead did this with another function (`reExtendMkDerivation`), then it would be usable in key places without causing regressions for single extensions.
