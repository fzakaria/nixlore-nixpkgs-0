From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 17:06:06 +0000
Message-ID: <441108.c3271575125@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271575125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Structured data for aliases goes in `__aliases` at top level or in a scope; e.g.
> 
> ```nix
> __aliases = {
>   hottest-program-of-1999 = mkBrokenAlias "25.11";
>   abandoned-upstream = mkDeprecatedAlias "25.11";
>   libpointless = mkUnusedAlias "25.11";
>   unloved = mkUnmaintainedAlias "25.11";
>   firefox_3 = mkInsecureAlias "27.11"; # lone remaining user was very passionate
>   # These warn in 25.11, throw in 26.05 or if `!config.allowAliases`.
>   renamedPackage = mkRenameAlias "25.11" "renamed-package";
>   complicatedFull = mkAlias {
>     since = "25.11";
>     message = "use `complicated.override { … }` to set feature flags";
>     # Without `package`, this would be an unconditional `throw`.
>     package = complicated.override {
>       withBells = true;
>       withWhistles = true;
>       withKitchenSink = true;
>     };
>   };
> };
> ```

I like this in principle. `package` might not be correct for all cases, we do have aliases for package *sets*, too. Quite often, because a lot of package sets are passthru's of other derivations. For example `emacsPackages = emacs.pkgs` etc.

> These functions don’t actually return things that throw or warn, just structured data representing the alias. When we tie together a scope to inject splicing and so on, we also populate it with the appropriate values corresponding to the contents of `__aliases`. _Ideally,_ we include throws even if `!config.allowAliases`, and ensure that `callPackage` detects `__aliases ? name && !config.allowAliases` and give a useful error; the only issue I can imagine this having is perf.

There is another practical problem: The `callPackage` stuff is in `lib/`, but at this stage, you don't have access to `config`.

> Then, we’d also ensure that any aliases with a `since` that are due for removal will fail CI – I guess we could simply include them even if `config.allowAliases`, or something? – and document dropping them in the release wiki.

This part should work, yes.

---

That doesn't address the part that I meant with "this won't work for CI" though: I still read "when aliases are disabled, add throws". But that won't work for CI, at least for the foreseeable future.

Let's assume we do this:

```nix
__aliases = {
  hottest-program-of-1999 = mkBrokenAlias "25.11";
};
```

When `config.allowAliases = true;`, we will surely have a top-level attribute that has `throw "removed because it was broken"` as its value. That's what we currently do. I do understand your proposal to say that we also do this when `allowAliases = false`, though.

But this immediately breaks Eval, because it will hit this throw when going through all packages.

The only way for the first Eval step to succeed is:
- not have the attribute at all (that's currently the case, but gives us bad error messages exactly along the lines of "WTF, I *know* this package exists")
- have the attribute return `null` (probably even worse)
- have the attribute return a regular attrset without recurseForDerivations (also not helpful at all)
- have the attribute return a derivation that is `meta.available = false` - this will be filtered out by Eval, `nix-env -qa` etc. - yet it can still carry a `throw` in it, when something else than `meta` is evaluated.

This dummy derivation could probably have an internal attribute that carries the throw as well - and `callPackage` could just try to evaluate that attribute if present. This would keep all the logic about `config.allowAliases` in the function generating this dummy derivation from a structured alias.
