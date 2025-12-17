From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/setup-hooks/multiple-outputs.sh: export varNames
Date: Wed, 17 Dec 2025 23:13:21 +0000
Message-ID: <471627.c3667549228@nixpkgs.nixlore.dev>
In-Reply-To: <471627@nixpkgs.nixlore.dev>
References: <471627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471627#issuecomment-3667549228
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see anything in the `libxmlb` package definition that refers to `$outputLib`, which I guess could be indicative of aforementioned problem. Do you think this is the only kind of solution? It just doesn't feel quite right architecturally.

Yeah, there is some confusing stuff going on already: `libxmlb` uses `gobject-introspection` (if `withIntrospection`), which is used during the build to generate a file `$lib/lib/girepository-1.0/Xmlb-2.0.typelib`.

We [patch `gobject-introspection`](https://github.com/NixOS/nixpkgs/blob/e0f251737a1bcd98dcd8a5714302de74bebc210e/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch) which adds `store_path = os.environ.get(os.environ.get("outputLib")) if "outputLib" in os.environ else None`. This apparently allows the progress that generates `$lib/lib/girepository-1.0/Xmlb-2.0.typelib` to set it up correctly.

If this environment variable is not available (e.g. for `__structuredAttrs = true;`), the output file `$lib/lib/girepository-1.0/Xmlb-2.0.typelib` then contains a reference to `$out` instead of `$lib`, which causes a cyclical reference since `$out` also references `$lib` in all cases (and this seems to be correct behaviour, referencing a library).

A more local fix would be to add `export outputLib` to `libxmlb`, which did also solve the problem for me. But since I'm not intimately familiar with either the package itself or the whole multiple outputs machinery this is more of a draft/RFC thing to see if a general solution is possible/warranted.

When `__structuredAttrs` is set, variables like `$lib` itself are still exported/available, so I didn't think it was necessarily a huge leap to have `$outputLib` available as well, but maybe it should go the other direction entirely.
