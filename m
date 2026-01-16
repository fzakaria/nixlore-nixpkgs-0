From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: Add config.derivationMeta
Date: Fri, 16 Jan 2026 19:00:17 +0000
Message-ID: <466932.c3761386844@nixpkgs.nixlore.dev>
In-Reply-To: <466932@nixpkgs.nixlore.dev>
References: <466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466932#issuecomment-3761386844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whole new nix feature

> adds complexity to nix

Barely any. If anything it makes Nix *more predictable* because this further breaks down the myth that outputs would have unique derivations that create them.

> a substantial testing/stabilization process

It's a small feature, unlike the easier-to-understand work like the new CLI or Flakes that you're used to thinking about.

> and in parallel focus on content-addressed derivations for reducing rebuilds?

I wouldn't have realized (both meanings) this possibility if it wasn't for documentation work on CA.

`ca-derivations` is a larger feature, and its experimental phase has shown the need for multiple changes.
Modulo meta is simpler and could easily be completed before CA derivations, with minimal effort.

Also note that hash modulo is orthogonal to CA derivations, and even when we have CA derivations, input addressing will still serve its own purpose for builds that do not have rewritable outputs, or which don't have the right workarounds in place.

So we have three features of increasing complexity and usefulness.
1. meta in output hash
2. meta outside output hash
3. ca derivations

2 and 3 are mutually beneficial, but 1 -> 2 requires changes in derivation tooling.

Doing 2 and 3 is less total work than 1, 2 and 3, and skipping 2 means we have some unnecessary rebuilds and no progress on the timeouts issue.

I strongly suggest we do 2 and 3, but if we urgently need a temporary meta extraction functionality, I won't stop you from also doing 1 if you accept that the format will be improved.
