From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sat, 20 Jun 2026 20:48:42 +0000
Message-ID: <520174.rc3447486924@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3414753498@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3414753498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3447486924
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -24,7 +27,33 @@ let
> [...]
> +        # on attrsets too, since it may let us avoid recursing
> +        lhs == rhs || isAttrs lhs && matchAttrs lhs rhs
> +      )
> +    ) (attrNames pattern);
> +
> +  removeAssertions = flip removeAttrs [ "assertions" ];
> +  abis = mapAttrs (
> +    _: abi: if abi ? assertions then removeAssertions abi else abi

Looking at the cppnix source:
```cpp
static void prim_removeAttrs(EvalState & state, const PosIdx pos, Value ** args, Value & v)
{
    state.forceAttrs(*args[0], pos, "while evaluating the first argument passed to builtins.removeAttrs");
    state.forceList(*args[1], pos, "while evaluating the second argument passed to builtins.removeAttrs");

    /* Get the attribute names to be removed.
       We keep them as Attrs instead of Symbols so std::set_difference
       can be used to remove them from attrs[0]. */
    // 64: large enough to fit the attributes of a derivation
    boost::container::small_vector<Attr, 64> names;
    names.reserve(args[1]->listSize());
    for (auto elem : args[1]->listView()) {
        state.forceStringNoCtx(
            *elem, pos, "while evaluating the values of the second argument passed to builtins.removeAttrs");
        names.emplace_back(state.symbols.create(elem->string_view()), nullptr);
    }
    std::sort(names.begin(), names.end());

    /* Copy all attributes not in that set.  Note that we don't need
       to sort v.attrs because it's a subset of an already sorted
       vector. */
    auto attrs = state.buildBindings(args[0]->attrs()->size());
    std::set_difference(
        args[0]->attrs()->begin(), args[0]->attrs()->end(), names.begin(), names.end(), std::back_inserter(attrs));
    v.mkAttrs(attrs.alreadySorted());
}
```
It does seem to allocate, even if the attribute set doesn't define `abi`. This is very cold code, so whichever version we use barely matters.
