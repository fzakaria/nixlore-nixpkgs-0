From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: add `apply` option
Date: Fri, 05 Jun 2026 16:07:36 +0000
Message-ID: <528474.c4633369885@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474#issuecomment-4633369885
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worth adding a test?

I'd usually add a test, either initially or after getting some buy-in from maintainers.

This change felt trivial enough to not justify a test, but I'm happy to add one if that makes the difference between merging/rejecting 🙂

> I'm not sure how type-merging works for submodules in detail top of my head.

Do you mean the `functor` and `substSubModules` ([see here](https://github.com/NixOS/nixpkgs/blob/1c60fcf543eb42d0b40b676fcce1d57935d012f5/lib/modules.nix#L1489-L1501))? Or the actual submodule-type's `merge`?

Here, the `apply` function is applied to `configuration.config`, i.e. after the submodule definitions have been merged using `evalModules`.

You might argue that it makes more sense to pass `apply` the entire configuration and have the default `apply` be `getAttr "config"`. On one hand, that offers more flexibility; on the other, it seems like it'd open up even more footguns.

Most use-cases for a more powerful `apply` could be handled with an internal `finalConfig` sub-option and an `apply = config: config.finalConfig` function.

> With apply after merge the result may deviate from type, this was true in mkOption as well. but an anti-pattern there.

I can see why it'd be an anti-pattern in the general case, but we've also had option-shape transformations in places like `meta.maintainers`. The type's `merge` has also been used to transform option shapes in other places, e.g. `coercedTo`.

I'm not sure I'd call that an anti-pattern, although I agree it can introduce footguns.
