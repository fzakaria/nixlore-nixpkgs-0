From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Sat, 29 Aug 2026 14:42:07 +0000
Message-ID: <549486.rc3886856425@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3886856425
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,61 @@ replaceVarsWith {
> [...]
> +Any reference left behind by a build tool, e.g. a compiler path embedded in a generated file, can therefore pull in a much larger closure than intended.
> +Such references might even fail the build outright if it forms a reference cycle or violates [`disallowedReferences`](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-disallowedReferences).
> +
> +`nuke-refs [-e <path>]... file...` replaces unwanted references in each `file` in place.
> +Pass one or more `-e path` arguments to keep certain store paths from being replaced.
> +
> +::: {.note}
> +`nuke-refs` replaces the 32-character hash of each store path with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee` and keeps the rest of the path.

```suggestion
`nuke-refs` replaces the hash of each store path with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`
```

I would drop that detail so its easier to read. We should talk a lot about store paths.
no need to mention the exact hash size everywhere. 

That it keeps the rest of the path seems logical?
