From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Tue, 14 Apr 2026 00:56:30 +0000
Message-ID: <509749.c4240558232@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4240558232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see path _strings_ as somewhat of an antipattern¹, and `outPath` is more clearly meant to be a "real" file as opposed to `__toString` which, judging by its name could be anything.
Generally I would expect that
- attrsets that "implement the local file location interface" to have an `outPath` attribute
- attrsets that can be rendered to a string for whatever purpose (often display or perhaps config file format), those only implement `__toString`.

Do we _really_ need to support `__toString` here?
It seems to be largely redundant, while enabling the erroneous importing of things like module options.

For instance, the following expression:

```nix
nix-repl> n = nixos {};
nix-repl> (lib.evalModules { modules = [ n.options.services.postgresql.dataDir ]; }).config
```

This currently results in a reasonable error message:
```
[...]
       error: Expected a module, but found a value of type "option".
       A module is typically loaded by adding it to the imports = [ ... ]; attribute of an existing module, or in the modules = [ ... ]; argument of various functions.
       Please make sure that each of the list items is a module, and not a different kind of value.
```

but in the new situation with `__toString` support, this would result in:

```
[...]
       error: string 'services.postgresql.dataDir' doesn't represent an absolute path
```

Without the `__toString` part, this looks great to me though!

-----

¹ it being an antipattern except perhaps when importing from a fetched source
