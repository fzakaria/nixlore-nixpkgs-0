From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `optional cond [...]`
Date: Sat, 05 Sep 2026 09:37:18 +0000
Message-ID: <560097.c5550935330@nixpkgs.nixlore.dev>
In-Reply-To: <560097@nixpkgs.nixlore.dev>
References: <560097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560097#issuecomment-5550935330
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, neat!

For the record, my (too invasive) preferences regarding optional(s), based on the fixups I've done while working on `__structuredAttrs`,  would be:
* Do not allow mixed use of `optional` and `optionals` in the same list, it's error prone and makes things harder to read (imo) since the indentation pattern gets broken.
* Teach the formatter that if one of the `optionals` has a list that is multiline, then all should be multiline. E.g. disallow this for similar reasons:
```
  foo = [
    ...
  ]
  ++ optionals bar [
    ...
  ]
  ++ optionals baz [ ... ];
```

But this comes at the cost of more vertical space, which is one reason why I expect people generally won't like it.

Extremist opinion: I actually don't like that `optional` exists at all!
