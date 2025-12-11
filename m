From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.recursiveUpdate: check if merge is necessary
Date: Thu, 11 Dec 2025 16:55:21 +0000
Message-ID: <469516.c3642844463@nixpkgs.nixlore.dev>
In-Reply-To: <469516@nixpkgs.nixlore.dev>
References: <469516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469516#issuecomment-3642844463
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready for review - would appreciate if someone could trigger the eval report.

I am curious if I can find someone to nerdsnipe. The new versions of `recursiveUpdate` and `recursiveUpdateUntil` both run `intersectAttrs` on every single recursive call. The idea is that on average, merged attribute sets will be more disjoint than they are similar. The best case is two completely disjoint sets:

```nix
lib.recursiveUpdate { foo = 1; } { bar = 2; }
```

This is safe to just `//`, and we don't need to recurse at all. The average case is something that may be non-disjoint at the top, but gets disjoint rather quickly into the recursive calls:

```nix
lib.recursiveUpdate { a.b = 1; } { a.c = 2; }
```

While the worst case is two deeply nested attribute sets:
```nix
lib.recursiveUpdate { a.b.c.d.e.f.g = 1; } { a.b.c.d.e.f.g = 2; }
```

The question is: at what level of "similarity" does the recursive `intersectAttrs` become no longer worth it? I _believe_ it to be worth it on average (and I hope the eval report will help to confirm this) but I'm curious if people smarter than me can help figure out how to quantify this.
