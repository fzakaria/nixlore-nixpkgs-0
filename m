From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Thu, 30 Oct 2025 17:40:49 +0000
Message-ID: <456527.rc2478979686@nixpkgs.nixlore.dev>
In-Reply-To: <456527.patch.b6d112f72f14@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev> <456527.patch.b6d112f72f14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#discussion_r2478979686
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -231,17 +231,34 @@ let
> [...]
> +      arg: lib.warn msg (v arg)
> +    else if lib.isList v then
> +      map (lib.warn msg) v
> +    else if lib.isString v then
> +      # Unlike the other cases, this changes the type of the value and
> +      # is therefore a breaking change for some code, but it’s the best
> +      # we can do.
> +      { __toString = lib.warn msg (lib.const v); }

This is currently a breaking change for at least the `system` attribute.
I think this is wrong this issues a partially applied const lambda, e.g. for `system`:

```
nix-repl> lib.warn "test" (lib.const stdenv.hostPlatform.system)
trace: evaluation warning: test
«lambda const @ /home/leona/dev/nixpkgs/lib/trivial.nix:75:14»
```

Real-life case:
```
error: expected a string but found a set: { __toString = «thunk»; }
at /nix/store/7divxsfsyx5v5xdpa3h5yrclsl7f7f73-source/packages/default.nix:9:49:
    8|     in
    9|     builtins.mapAttrs (name: _: self.packages.${final.system}.${name}) pseudoPkgs;
     |                                                 ^
   10|
```

I don't see why `lib.warn msg v` wouldn't work here too, as when I change this to that, at least nix eval outputs the correct solution (and for `nix repl` too of course):

```
$ nix eval -f . system
trace: evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
"x86_64-linux"
```

that would also work with `toString`:

```
nix-repl> toString  (lib.warn "test" "bla")
trace: evaluation warning: test
"bla"
```
