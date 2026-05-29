From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 15:54:57 +0000
Message-ID: <525519.c4577212104@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4577212104
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the partition way might be slower, judging by the stats diff - let me take a look at a speedup.

[Interesting](https://github.com/NixOS/nixpkgs/actions/runs/26632178768?pr=525519#summary-78484027316). I don't see why a `partition` would be any different to a `filter`? The same predicate is evaluated against every definition 🤔 

(I was actually assuming that `nulls.wrong == []` would be faster than the original `length nulls == length defs`, as we don't need to count lengths)
