From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 21:16:05 +0000
Message-ID: <583020.c6642316029@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#issuecomment-6642316029
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least in Nix 2.35 inherit (x) y in an attrset is worse than y = x.y due to an additional env.

Can reproduce - ew. cc @xokdvium - is [the last commit](https://github.com/NixOS/nixpkgs/pull/583020/changes/40440ef72d405d5beb86f380adbaee483ddeebaf) saving thunks just an artifact of NIX_SHOW_STATS, or does nix allocate a thunk for `inherit (foo) bar;` compared to `bar = foo.bar;`?

>  You can cherry-pick or not the commits for the alternate path.

I'm struggling to get my head around how your alternate version of saving the `isAttrs` works, so I'll go with mine for now. Pushed a fix to `prefix` and removal of `inherit ()`.

> Fully human review.

Thanks :)
