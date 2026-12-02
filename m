From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.modules: performance optimizations (round 4)
Date: Wed, 02 Dec 2026 18:56:53 +0000
Message-ID: <596454.c7355393579@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454#issuecomment-7355393579
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to implement the third one. We just need to parameterize `mergeDefinitions` over the evaluation function (this is done in c8de441399d3). This means it'll fall back to the correct priority. 

This should account for most behavior changes. There are still two differences I've found:
- When you try to read from an unset default, the error is slightly less lazy. This shows up exactly once in HM (at least for my config). However, I think relying on this could be categorized as a bug in HM. I'm looking into whether other module sets use this.
- One module system test fails ([this one](https://github.com/llakala/nixpkgs/blob/c8de441399d3ed3610738df121ae7053625c9b78/lib/tests/modules/mkDefinition.nix#L62)). This is marked as a current limitation inside the test, though, so maybe it's actually a _fix_?
