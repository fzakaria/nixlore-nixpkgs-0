From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reserve a top-level "alt" attrset for overlaying onto
Date: Tue, 21 Oct 2025 08:33:07 +0000
Message-ID: <452282.c3425416255@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282#issuecomment-3425416255
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some unstated problems here, but getting caught in an unpleasant PR review with certain mods is one of them.

Wait, what? I am confused. Is this about my review? This seems very unrelated - can you elaborate?

> Overlays can be lazy-loaded if do not modify the top-level attrset and are placed behind something thunkable. Packages that are behind such a namespaced overlay don't consume eval resources until the namespace is thunked, unlike top-level Nixpkgs packages.

Attrsets are lazy in their values, but not in their names. You'd have to add a *crazy* big number of packages via overlay to make a difference here, I believe. 

Also https://github.com/NixOS/nixpkgs/pull/452282#issuecomment-3408487518 is much better for evaluation performance, because you avoid the overlay entirely.

> Your example of `makeScope`/`makeScopeWithSplicing'` is fine for your own machine but it's not intuitive and not documented how that would be integrated downstream for other people.

Should we rather work towards documenting this better?

---

I still don't see any argument to do this PR.
