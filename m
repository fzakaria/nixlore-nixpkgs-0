From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Fri, 14 Aug 2026 08:45:33 +0000
Message-ID: <549486.rc3782324948@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3782324948
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,45 @@ replaceVarsWith {
> [...]
>  :::
> +
> +## `pkgs.nukeReferences` {#pkgs-nukereferences}
> +
> +`pkgs.nukeReferences` provides the `nuke-refs` program, which replaces references to the Nix store in the given files with a non-existent path (`/nix/store/eeee...`).
> +[Nix scans all outputs for nix store references, and registers them as runtime dependencies](https://nix.dev/manual/nix/2.34/store/building.html#processing-outputs).
> +Any reference left behind by a build tool, e.g. a compiler path embedded in a generated file, can therefore pull in a much larger closure than intended, or even fail the build outright if it forms a reference cycle or violates [`disallowedReferences`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-disallowedReferences).
> +`nuke-refs` can be used to scrub such unwanted references.

Just say what it does. (No `can be used to`, `maybe` )
```suggestion
`nuke-refs` replaces unwanted references.
```

Decide on one verb and use it consistently (scrub / replace / keep / exclude/ nuke )
