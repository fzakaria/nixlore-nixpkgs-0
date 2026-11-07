From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lib.modules: further performance cleanups
Date: Sat, 07 Nov 2026 01:25:40 +0000
Message-ID: <583396.c6700310504@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396#issuecomment-6700310504
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Commit 3
> 
> * This commit also makes me want `fixupOptionType` merged into `mergeOptionDecls` to unify the implementations. There's already a TODO comment for this. Ideally we would merge in `evalOptionValue` too, but we need that for `lib.types`, sadly.

I did this as a precursor commit. I had to make the function idempotent.

> * We can inline `declarations` into the attrset, and for the error message case, just read from `opt.declaration`.

Did so.

> * Same idea for `type` (`res` can just read from it). We could even use something like `${if getSubModules != null || !opt ? type then "type" else null}` in the merge. This would cost an extra attrset lookup for checking the warning, though.

I didn't do this one, since in my testing it cost about 24k more thunks and 45k more lookups. Passing `opt.type` to `mergeDefinitions`/`throwReadOnly` needs a thunk for the select, where the plain type variable needs none.

> * I think this has a behavior difference with `options = []`. In `fixupOptionValue`, it's not included if `opt.type.getSubModules or null == null`.

`fixupOptionType` doesn't add it, true, but `mergeOptionDecls` always set options (`[ ]` when there are no submodules), so it was always present and `[ ]` after the fixup. I compared the evaluated option attrsets against master for plain, untyped, submodule, readOnly and apply options, and they're identical.

Happy to be wrong here, but I don't see it yet.

> ### Commit 4
>
> - addPrefix should be inlined.

Did it.

> - We should do let nested = ... in if nested.unmatchedDefns == [ ] then nested else {, rather than constructing a new attrset every time.

I didn't return nested directly, because checking `nested.unmatchedDefns == [ ]` forces the whole subtree's definitions whenever an option under it is looked up. Then `config.a = if options.a.b.declarations != [ ] then … else …;` recurses forever.

I added that as a regression test.

> ### Commit 5
>
> - We can inline pushedDownDefinitions as a function.

Done. There's no `pushedDownDefinitions` binding any more. The definitions are pushed down right where the code descends into a name, reusing the `defns'` binding that's already there instead of looking `rawDefinitionsByName.${name}` up again.

That alone saved about 6.4k envs, 6.4k function calls and 15.6k thunks. Amazing.

> - It might be worth it to save on the `concatMap` with an `if rawDefinitionsByName ? ${name} then main-case else []`. depends on how often it triggers, and should be tested with `builtins.trace`.

Did it. The guard skips the `concatMap` for about 2.4k of the ~6.4k names the code descends into, saving 2.4k each of primop calls, thunks and lookups, with nothing going up. Nice.

> ### Commit 6

> - I'm untrustworthy of all this ? when it comes to performance.

Yeah, I split it into plain destructuring at each site, no `?` defaults. Turns out that's 13k fewer thunks than the formals version on the minimal config.

I also took your renaming idea for later.

> ### Commit 10

> - I would drop this one.

Done.

> isOptionDecl patch

This one broke tests. 

- Test 670 (that's `options-type-error-typical.nix`): `options.result = lib.types.str;`, i.e. `mkOption` was forgotten, so `_type = "option-type"`.
- Test 671 (that's `options-type-error-typical-nested.nix`): the same mistake one level deeper, at `result.here`.
- Test 672 (that's `options-type-error-configuration.nix`): `options.result = lib.evalModules { … };`, so `_type = "configuration"`.

Because of how `or` binds, `throwDeclarationTypeError` can never run, so these tests get "An option declaration for result._type has type string…" instead of the "wrap it in mkOption" hint.

I tried a corrected version that keeps the error but it cost about 27k extra lookups, since ? rejects non-options without counting a lookup. So I dropped it.

> lib/modules/dischargeProperties: avoid isBool

I picked it. Comparing the condition against `true` and `false` directly avoids a primop call per `mkIf`, while still rejecting non-Boolean conditions.

Wins vs. parent:

- 12k fewer thunks
- 12k fewer primop calls
