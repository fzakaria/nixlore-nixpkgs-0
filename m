From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Tue, 30 Sep 2025 17:02:26 +0000
Message-ID: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added extensibility to option types created with `mkOptionType`. This is implemented by adding an optional argument `self` to the type function, which is used like this:

```nix
mkOptionType (self: {
  name = "test";
  description = self.name;
})
```

Additionally, `__constructor__` and `extend` were added, working the same way as elsewhere (`lib.makeExtensible`).

Moreover, `functor.type` was improved: a new argument `__constructor__` was added to `mkOptionType`, which preserves the original function with all arguments after `self` unapplied (so if you want to add arguments to the type, **the first argument must always be `self`**). For example:

```nix
# fooType == fooType.__constructor__
fooType = mkOptionType (self: {
  name = "foo";
  description = self.name;
})

# barType types.str "" == (barType types.str "").__constructor__ types.str ""
barType = mkOptionType (self: forExampleElemType: blabla: {
  name = "bar";
  description = self.name;
})
```

All extensions in `__constructor__` are preserved, see https://github.com/yunfachi/nixpkgs/blob/393b9e8196fd9285c206da5e4bd29ea4b312238e/lib/types.nix#L309-L313 :

```nix
extendedBarType = ((barType types.str "").extend (final: prev: { name = "extendedBar"; })).__constructor__
```

## Key points to note

* Arguments for initializing a type should now be specified **inside** `mkOptionType`, not outside (**Not a breaking change!** `extend` simply doesn't apply to arguments outside).
* If `mkOptionType` has arguments, the first must always be `self` (**Still not a breaking change**, because before this PR, `mkOptionType` couldn't accept functions at all - it only accepted attrsets).
* `__constructor__` can be passed as an argument to `mkOptionType` and can also be overridden in `.extend`.
* `__constructor__` tracks type extensions. For a type with one argument (excluding `self`) (pseudocode): `__constructor__ = x: (prev.__constructor__ x).extend ext`.
* `defaultFunctor` now accepts `self` from `mkOptionType` (With full backward compatibility, of course. Once most types have been refactored to the new system, we can deprecate passing a string to `defaultFunctor`) and uses `__constructor__` for `functor.type`.

## Things to be done

* [x] improve naming
* [x] documentation
* [x] refactor all uses of `mkOptionType`
* [x] tests

I think this fixes #396021, let me know if it doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447536
base-commit: 63bdb5d90fa2fa11c42f9716ad1e23565613b07c
