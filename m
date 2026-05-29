From: "IzuCha" <IzuCha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: typeOf returns `"set"` for functors
Date: Fri, 29 May 2026 18:30:33 +0000
Message-ID: <525669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525669
X-GitHub-Login: IzuCha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nix repl`:

```nix
nix-repl> :lf github:nixos/nixpkgs?ref=2f6693b8e559782230e116f5262c7527a85259f4
nix-repl> f = x: x
nix-repl> g = lib.mirrorFunctionArgs f f
```

Both functions act the same when called:

```nix
nix-repl> f "test"
"test"

nix-repl> g "test"
"test"
```

But `f` is a lambda and `g` is a [functor](https://noogle.dev/md/tutorials/functors/):

```nix
nix-repl> f
«lambda @ «string»:1:2»

nix-repl> g
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /nix/store/0g1phlns5rn4nc8xixjvxhk4xpcz60hn-source/lib/trivial.nix:1183:19»;
}
```

Which causes `lib.typeOf` to return `"set"` instead of `"lambda"` for `g`:

```nix
nix-repl> lib.typeOf f
"lambda"

nix-repl> lib.typeOf g
"set"
```

**This can lead to hard to catch bugs.** For example, I had a function that worked as expected when called with a lambda, but it didn't work properly when called with a functor because it handled attribute sets differently. This is difficult to catch because lambdas and functors act similarly in most situations.

I don't know what the fix should be, but it should probably be at least documented.

---

Relevant behavior from other functions:
* `builtins.isFunction` returns `true` for lambdas and `false` for functors.
* `lib.isAttrs` returns `false` for lambdas and `true` for functors (it might be a good idea for this to be documented as well).
* `lib.isFunction` returns `true` for both, because it handles functors.
https://github.com/NixOS/nixpkgs/blob/2f6693b8e559782230e116f5262c7527a85259f4/lib/trivial.nix#L1127-L1131

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525669
