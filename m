From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: keep other attributes of `f` in `setFunctionArgs`
Date: Sat, 25 Oct 2025 07:21:52 +0000
Message-ID: <455340.c3446055813@nixpkgs.nixlore.dev>
In-Reply-To: <455340@nixpkgs.nixlore.dev>
References: <455340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455340#issuecomment-3446055813
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. previously one could turn any attribute set into a functor after this change that wouldn't be possible anymore.

Yes, now this function will do exactly what is expected of it. After all, it's `setFunctionArgs`, not `createFunctionWithArgs`.

> 2. previously it always wrapped the function f independend of its type.

And I don't see any advantages in this.
In my opinion, `__functor = self: { foo = 1; }` from your example doesn't make any sense, since attempting to call the parent of this functor would result in an error about trying to call an attrset `{ foo = 1; }` instead of a function.

> plain attribute set <- we need to add __functor to preserve backwards compatibility

I think you're right, and this would be more consistent with the current implementation of `lib.functionArgs`:
```nix
functionArgs =
  f:
  if f ? __functor then
    f.__functionArgs or (functionArgs (f.__functor f))
  else
    builtins.functionArgs f;
```
Because it checks `f ? __functor` and not `f ? __functionArgs`, an attrset with `__functionArgs` but without `__functor__` is treated as a plain attrset, whereas the new `setFunctionArgs` already treats `f` being an "functor" attrset, not a plain attrset.

I can suggest two solutions:
1. Adapt `lib.functionArgs` to the new `lib.setFunctionArgs`:
```nix
functionArgs =
  f:
  if f ? __functionArgs then
    f.__functionArgs
  else if f ? __functor then
    functionArgs (f.__functor f)
  else
    builtins.functionArgs f;
```
2. Adapt the new `lib.setFunctionArgs` to `lib.functionArgs`:
```nix
setFunctionArgs =
  f: args:
  if f ? __functor then
    f
    // {
      __functionArgs = args;
    }
  else
    {
      __functor = self: f;
      __functionArgs = args;
    };
```
The choice basically comes down to whether `__functionArgs` in an attrset without `__functor` should be considered internal or not. Personally, I think it should be (the first solution). What do you think?
