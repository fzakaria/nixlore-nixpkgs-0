From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Fri, 26 Sep 2025 14:39:08 +0000
Message-ID: <446056.c3339005482@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3339005482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not really. The only way this triggers is if you embed a lot of strings directly into the binary, which apparently is not the case for TigerBeetle, Bun, River, etc. It also heavily depends on just how many strings are embedded - in Ghostty 1.2 we added new Unicode tables that I suspected brought our total usage over the "limit". In reality there isn't a single limit, but rather the limit decreases as core count goes up, so the limit we want to set is _completely dependent on the needs of any given project_.
> 
> Given all of this and the fact that upstream Zig has marked the root issue as something they'd like to iron out for 0.15.2, I don't think it makes sense to add this wrapper to the compiler itself. If that fix does land in 0.15.2 I might even consider backporting the 1.2.x releases to use Zig 0.15 instead of 0.14 — my original plan is to switch to Zig 0.15 for 1.3.x, but plans might have to change now.

However what we should introduce in our zig builder is -j$NIX_BUILD_CORES... but this is orthogonal to this PR.
