From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: properly handle NixOS modules imported by directory name
Date: Mon, 09 Nov 2026 14:19:02 +0000
Message-ID: <585212.rc4513721968@nixpkgs.nixlore.dev>
In-Reply-To: <585212.patch.7f4c8d4453be@nixpkgs.nixlore.dev>
References: <585212@nixpkgs.nixlore.dev> <585212.patch.7f4c8d4453be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585212#discussion_r4513721968
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -114,10 +114,21 @@ let
>      ++ lib.concatMap (teamPings { inherit attrPath; }) (package.meta.teams or [ ])
>    ) attrPathsToGetMaintainersFor;
>  
> +  # Imports of directories have the effect of importing default.nix in that directory.
> +  # The `owners` argument, may (or may not) be represented by just the directory path;
> +  # in the `file` argument, it will be represented by the full path to default.nix.
> +  # If `file` ends with "/default.nix", we need to match against both.

In an ideal world, the module system would be smart enough to notice that it is importing is a directory where the actual module is a `default.nix` file, and the fallback `_file`[^1] would include the `/default.nix` suffix. In addition to CI not needing a special case, this would also benefit other consumers of module location, such as code references from docs, definition/declaration locations in warnings and errors, etc.

Checking `isDirectory file && pathIsRegularFile (file + "/default.nix")` on a hot path at eval time could get expensive though, so I suspect that's why the module system doesn't do this already.[^2] It'd also need to take care to only set the _default_ `_file`, so that explicitly defined `_file`s are not affected.

[^1]: `_file` is the name of the module location. The module system provides a default based on the imported path, or modules can override it explicitly.
[^2]: cc @roberth, @hsjobeki, for thoughts on whether this is solvable in the module system (and whether the cost is reasonable). Presumably it'd be implemented in [`unifyModuleSyntax`](https://github.com/NixOS/nixpkgs/blob/615759ba9e2267a24c2008f7e9e63a66be95d011/lib/modules.nix#L645), and other places like [`collectModules`'s `loadModule` wrapper](https://github.com/NixOS/nixpkgs/blob/615759ba9e2267a24c2008f7e9e63a66be95d011/lib/modules.nix#L421) and helpers like [`importApply`](https://github.com/NixOS/nixpkgs/blob/615759ba9e2267a24c2008f7e9e63a66be95d011/lib/modules.nix#L2370) and/or [`setDefaultModuleLocation`](https://github.com/NixOS/nixpkgs/blob/615759ba9e2267a24c2008f7e9e63a66be95d011/lib/modules.nix#L622).
