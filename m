From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Tue, 03 Mar 2026 11:12:20 +0000
Message-ID: <495873.c3990312638@nixpkgs.nixlore.dev>
In-Reply-To: <495873@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#issuecomment-3990312638
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Section ordering: Examples before Types:
> - Examples are concrete, types are abstract: readers understand a concrete usage example faster than a type signature.

Majority of the existing lib functions use the ordering:
- description
- inputs
- outputs
- type
- examples

which is why I have ordered the new type signatures that way and also "fixed" some of the outliers.

Of course current situation should not be an obstacle for possible improvements, but I think this deserves a separate discussion and existing docs should be updated afterwards depending on https://github.com/NixOS/nixpkgs/pull/495918.

> Type variables:
> - Concrete types start with uppercase: Int, String, Map, Bool, Derivation
> - Type variables start with lowercase: a, b, k, v, m

Yeah, that makes sense to me.

> If we use Map should we also use List instead of [] ?

I initially saw `{ ... }` was used for `attrs` similar to how `[ ... ]` was used for `list` on Noogle:
```
partition :: (a -> bool) -> [a] -> { right :: [a]; wrong :: [a]; }
```
```
groupBy :: (a -> String) -> [ a ] -> { [String] :: [a] }
```
for the builtin functions.

But then saw existing `Map` usage instead on nixpkgs, which is why I have changed to that myself.

But upon further look, I think nixpkgs also uses `{ ... }` for specific `AttrSet`s and this actually seems more prevalent, so I am going to switch to that.
