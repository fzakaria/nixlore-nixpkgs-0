From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Fri, 15 Nov 2024 15:25:31 +0000
Message-ID: <237776.c2479157084@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-2479157084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have rather many possible combinations of recursion, filtering, mapping, and ways to recombine information into a single attribute name.

Picking specific combinations of these strategies and giving a name to them isn't particularly helpful, especially if done in an ad hoc way (without much consideration for naming conventions that would effectively only serve to refer to those multiple strategies in ways that won't be as good as an actual programmatic decomposition of the problem). The [Fairbairn threshold] suggests that we wouldn't be making any progress towards making the library and programs more understandable that way (at best).

I think the problem _can_ be decomposed at the call site, taking the following shape:

```nix
someTraversal
  maybeSomeParameter
  (callbackParams:
    {
      ${attributeName} = callbackParams.value;
    })
```

Now this pattern doesn't look great, but it does convey all the information in a systematic manner, and unlike an semi-incoherent set of names, this is more like a useful skill that I believe is easy to learn, and can be taught (e.g. in the docs) with a few examples.

What are the choices for each strategy?

- Choice of the traversal
  - non-recursive: `concatMapAttrs`, with callback parameters `name: value:`
  - recursive: `concatMapAttrsRecursive`, with callback parameters `attrPath: value`

Note: we may want to change `concat` to `merge`; see "alternatives" in https://github.com/NixOS/nix/issues/11887

- Choice of filtering
  - non-recursive: `concatMapAttrs` with or without `optionalAttrs` in the callback
  - recursive: `concatMapAttrsRecursive` or `concatMapAttrsRecursiveUntil` (where `maybeSomeParameter` exists and determines which nodes qualify as `value` for the callback).
  
- Choice of naming (`attributeName` in the pattern)
  - `last attrPath`
  - `concatStringsSep "." attrPath`

- Bonus: you can return 0 to many attributes

Example: in the context of flakes, convert `legacyPackages` to a `packages` compatible flat attrset.

```nix
concatMapAttrsRecursiveUntil (_path: isDerivation) (attrPath: value: {
  ${concatStringsSep "." attrPath} = value;
})
```

Would `flattenAttrsRecursiveWithSep "." isDerivation` be better? Maybe, because I'm familiar with some of the other function names, but this creates a sprawl of functions that each have to be learned or looked up, whereas the example can be understood by knowing the basic functions. What's more, it will be easier to make most modifications, because you can edit right there how the attribute names are constructed, or how the values are filtered.

So I think a function like `flattenAttrsRecursiveWithSep` does not contribute to making the library easier to use.
Or maybe I'm wrong, but I think it would be prudent to start with a better primitive like `concatMapAttrsRecursiveUntil`, and only develop conveniences after that.

I'd happily accept a `flattenLegacyPackages {}` instead of a `flattenAttrsRecursiveWithSep`, because it is a proper abstraction that is named in its own terminology, and not a function that only seems to exists for the purpose of typing 10-20% fewer characters while obfuscating what really happens, despite all the good intentions.

tl;dr: start with `concatMapAttrsRecursiveUntil` and `concatMapAttrsRecursive`?

(btw the `x` + `xUntil` pattern is well established in this family of functions, so that's cheap; not all names should weigh equally when judging their cost/benefit. Having a good system reduces the cost a bit.)

Related:
- [concatMapAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.attrsets.concatMapAttrs)
- [foldAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.attrsets.foldAttrs)
- [zipAttrsWith](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.attrsets.zipAttrsWith)

[Fairbairn threshold]: https://wiki.haskell.org/Fairbairn_threshold
