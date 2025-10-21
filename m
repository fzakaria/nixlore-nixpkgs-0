From: "1def52" <1def52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reserve a top-level "alt" attrset for overlaying onto
Date: Tue, 21 Oct 2025 06:05:58 +0000
Message-ID: <452282.c3424844033@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282#issuecomment-3424844033
X-GitHub-Login: 1def52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_tl;dr: overlays that are additive and do not modify existing packages are eventually consistent, so reserve a location to consistently add new packages._

> I'm not convinced we're going to want to do this. This blocks a perfectly valid package name, for no good reason - or at least I can't see it, yet. Instead of adding more special stuff to `pkgs`, I think it would be better to remove. Ideally, `pkgs` would _only_ contain packages.

Then ideally packages would not be in a top-level namespace and then perfectly valid packages name can be reclaimed, like `lib`, `out`, `src`, or `rubyPackages_3_3`, etc. Seriously though, namespaces are already necessary because of naming clashing.

> Some questions:
> 
> Which problem are you trying to solve exactly? You listed a few, but clearly this is not solving all of them:

There are some unstated problems here, but getting caught in an unpleasant PR review with certain mods is one of them.

>  "evaluation overhead": How is this going to help with evaluation?

Overlays can be lazy-loaded if do not modify the top-level attrset and are placed behind something thunkable. Packages that are behind such a namespaced overlay don't consume eval resources until the namespace is thunked, unlike top-level Nixpkgs packages. Banishing games to an a overlay is an easy way to regain some eval and review resources with reasonable breakage effects, for example.

> "lack of conventions for composition": I don't see how this introduces any more conventions - overlays are free to add anything they want to `alt`, so the same problems will persist, right?

Overlays are free to add anything anywhere. If an overlay is restricted to only add attrs at a well-known location, then you have composition without collision, and overlays can refer to each other with reasonably clear error messages (by Nix standards). 

> "naming clashes": you'd have the same thing inside `alt` with multiple overlays.

Again, importing overlays using an indirection that enforces namespacing solves this.

> "no indication of which packages are original and which are overlayed": Once the package is used via `alt`, this information is also not present anymore, at least not for code referring to that package. So who exactly has that indication to tell the difference? The reader of the source code? There are probably better ways for that case.

Any package from `alt` is overlayed. Any package within Nixpkgs is potentially overlayed (via `import`, NixOS option, or ~/.config/nixpkgs/overlays.nix). The difference is between packages that *are* overlayed and packages that *might* be overlayed.

> Why is it important to know whether a package is coming from Nixpkgs or an overlay? What could you do with that information?

It's about the difference between applying an overlay and **hoping** your fixes make it all the way to the end of an eval pipeline or **getting an error** when the overlayed attribute isn't present.

> Why does this problem only exist at the top-level package set and not on nested package sets like `python3Packages` for example?

Nested package sets are a exceptional case but are still usuable, even with Python, the degenerate case in any example. As you said, `pkgs` is ideally only packages.

---

> > The recommended way of autonomously augmenting Nixpkgs is to apply overlays.
> 
> I don't think this is true. I think of overlays as the recommended way of deep-substituting dependencies of things that are already in Nixpkgs, not the way to add new things that aren't in the dependency tree. The only time I've had a desire to overlay new packages into Nixpkgs is when there's an open Nixpkgs PR introducing that package and I don't want to have to migrate more code when it lands. Are there other reasons?

You are right, it's not true or at least not universally true. Overlays are however "one special trick" that once learned can be applied it to many different problems. In the case of new packages that haven't landed in Nixpkgs yet, a new package declared within an overlay can be written in the same format as it would appear in Nixpkgs, and that makes it easier to migrant into Nixpkgs. And your downstream code remains the same, as you say.

---

> > I don't think this is true. I think of overlays as the recommended way of deep-substituting dependencies of things that are already in Nixpkgs, not the way to add new things that aren't in the dependency tree.
> 
> Yeah, I feel like overlays are too often seen as the go-to way of doing anything with nixpkgs. Imo a more reasonable approach is to just leave nixpkgs alone and put custom packages in their own detached package set using `makeScope`/`makeScopeWithSplicing'`. This avoids accidental substitution of packages while still allowing referencing nixpkgs packages through the `scope.callPackage` API.

Your example of `makeScope`/`makeScopeWithSplicing'` is fine for your own machine but it's not intuitive and not documented how that would be integrated downstream for other people.

> To be fair it has many issues. If you need cross-compilation support, getting the undocumented `makeScopeWithSplicing'` to work with all the edge-cases is a major headache.

Never make a recommendation that breaks cross-compilation.
