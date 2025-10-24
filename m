From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: keep other attributes of `f` in `setFunctionArgs`
Date: Fri, 24 Oct 2025 21:37:11 +0000
Message-ID: <455340.r3378947603@nixpkgs.nixlore.dev>
In-Reply-To: <455340@nixpkgs.nixlore.dev>
References: <455340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455340#pullrequestreview-3378947603
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea though this slightly changes the semantics:

1. previously one could turn any attribute set into a functor
after this change that wouldn't be possible anymore.

2. previously it always wrapped the function `f` independend of its type.

Before
```
setFunctionArgs { foo = 1; } { }
-> {
 __functor = self: { foo = 1; }
 __functionArgs = { };
 }
```
After:
```
setFunctionArgs { foo = 1; } { }
-> {
 foo = 1;
 __functionArgs = { };
 }
```
The change now returns attributes of the set, before that it could be argued that it is only a `lambda` not supporting polymorphism for attribute sets.

should we determine?

- function (lambda)
- functor
- plain attribute set <- we need to add `__functor` to preserve backwards compatibility

On the other hand it could be argued that passing plain `attribute` sets to `setFunctionArgs` shouldnt be done in the first place.
