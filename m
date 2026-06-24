From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: enable or-identifier rule
Date: Wed, 24 Jun 2026 16:19:22 +0000
Message-ID: <534962.r4564012130@nixpkgs.nixlore.dev>
In-Reply-To: <534962@nixpkgs.nixlore.dev>
References: <534962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534962#pullrequestreview-4564012130
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't see https://github.com/NixOS/nixpkgs/pull/475723 until now, but it is more of a workaround than an actual fix.

As identifiers, `or` and `"or"` are semantically identical. I suppose it just happens that current linting from nixd (libnixf-diagnose) and lix don't catch it when quoted?

```nix
nix-repl> a = { or = null; }

nix-repl> b = { "or" = null; }

nix-repl> a == b
true
```

If I'd reviewed #475723, I would've asked for inline comments at each use of `"or"` as an identifier, stating that it is a workaround for linting.

---

All the while the workaround works I'm fine re-enabling the diagnostic. But if nixd is ever updated to catch also `"or"` as an identifier, we'll need to disable it again or move usage to a dedicated file that can be excluded from diagnostics.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
