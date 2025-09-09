From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 19:13:59 +0000
Message-ID: <441108.c3271969115@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271969115
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this in principle. `package` might not be correct for all cases, we do have aliases for package _sets_, too. Quite often, because a lot of package sets are passthru's of other derivations. For example `emacsPackages = emacs.pkgs` etc.

That’s tricky because `lib.warnOnInstantiate` won’t work in that case. But I guess we can do a gross thing to traverse down and add it wherever is relevant. (Using `lib.warnOnInstantiate` means you don’t get warnings whenever you specifically avoid instantiation, either, but that’s probably a better UX trade‐off than `nix search` spewing a bunch of them.)

> There is another practical problem: The `callPackage` stuff is in `lib/`, but at this stage, you don't have access to `config`.

Eh – we’re already relying on the scoping/splicing machinery to make `__aliases` real and determine whether to add a warning or a throw, so it can just inject `__enableAliases` or something else gross like that. Doesn’t seem like a huge problem to me.

> That doesn't address the part that I meant with "this won't work for CI" though: I still read "when aliases are disabled, add throws". But that won't work for CI, at least for the foreseeable future.
> 
> Let's assume we do this:
> 
> ```nix
> __aliases = {
>   hottest-program-of-1999 = mkBrokenAlias "25.11";
> };
> ```
> 
> When `config.allowAliases = true;`, we will surely have a top-level attribute that has `throw "removed because it was broken"` as its value. That's what we currently do. I do understand your proposal to say that we also do this when `allowAliases = false`, though.
> 
> But this immediately breaks Eval, because it will hit this throw when going through all packages.
>
> The only way for the first Eval step to succeed is:
> 
> * not have the attribute at all (that's currently the case, but gives us bad error messages exactly along the lines of "WTF, I _know_ this package exists")
> * have the attribute return `null` (probably even worse)
> * have the attribute return a regular attrset without recurseForDerivations (also not helpful at all)
> * have the attribute return a derivation that is `meta.available = false` - this will be filtered out by Eval, `nix-env -qa` etc. - yet it can still carry a `throw` in it, when something else than `meta` is evaluated.
> 
> This dummy derivation could probably have an internal attribute that carries the throw as well - and `callPackage` could just try to evaluate that attribute if present. This would keep all the logic about `config.allowAliases` in the function generating this dummy derivation from a structured alias.

It seems easy for it to ignore these throws when `__aliases ? ${path}`. Then the “obsolete aliases that need removing” check can just make them `abort`s instead, or eval could check `__aliases.${path}.since`, or…

I am not sure how Hydra would feel about this, however; it’s possible we’d need to be smarter for that, or else just have a `noReallyDisallowAliases` that does the worse thing (but I don’t prefer this).

I don’t love the `meta.available` thing, because it means `lib.meta.availableOn stdenv.hostPlatform renamedPackage` isn’t caught on Hydra and isn’t warned about in user configs until it becomes a throw. (Although `lib.warnOnInstantiate` already causes that problem :( )
