From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Fri, 25 Jul 2025 15:35:03 +0000
Message-ID: <428293.rc2231443404@nixpkgs.nixlore.dev>
In-Reply-To: <428293.patch.9c00c9af7150@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.patch.9c00c9af7150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2231443404
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -605,6 +609,13 @@ let
> [...]
>        };
>  
> +      fileset = mkOptionType {
> +        name = "fileset";
> +        description = "fileset";
> +        check = isFileset;
> +        merge = loc: defs: unions (map (x: x.value) defs);
> +      };

```suggestion
        emptyValue.value = fileset.empty;
      };
```

Test case:
```
"${fileset.toSource { fileset = (evalModules { modules = [ { options.foo = mkOption { type = types.lazyAttrsOf types.fileset; }; config.foo.bar = mkIf false throw; } ]; }).config.foo.bar; root = ./.; }}" == "${builtins.path { filter = _: _: false; name = "source"; path = ./.; }}"
```

It'd be good to have some test cases in `lib/tests/modules.sh` and/or `lib/tests/misc.nix`.
