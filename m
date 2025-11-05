From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Wed, 05 Nov 2025 14:14:21 +0000
Message-ID: <442886.rc2494697913@nixpkgs.nixlore.dev>
In-Reply-To: <442886.patch.96acd099e164@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.patch.96acd099e164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2494697913
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },



Most of the time you want to create an option declaration + definition (maybe a `visible = false` or `internal = true` option).

If you really do want a module arg instead of an option, using the `_module.args` option is usually the way to do it.

If you need to be able to import modules from the thing you're binding, it's usually better to use lexical scoping (e.g. https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289708607) or use `lib.modules.importApply`, which exists specifically for this purpose:

https://github.com/NixOS/nixpkgs/blob/c4e9b72d0bf394509a3b2aff27be35b7e3c99b85/lib/modules.nix#L1953-L2001

I'd recommend clarifying that `specialArgs` usually _isn't_ what you want.

One way we can do that is copying the comment from `evalModules`:

```suggestion
  # This should only be used for special arguments that need to be evaluated when resolving module structure (like in imports).
  # For everything else, there's _module.args.
  specialArgs ? { },
```

But it's not great having to copy-paste and duplicate this throughout the repo...
