From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sat, 21 Nov 2026 12:42:01 +0000
Message-ID: <583190.rc4652519224@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4643731431@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4643731431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4652519224
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +          cp -rs ${joined}/* $out/
> +          # Remove the symlinked/read-only nix-support brought over by cp -rs
> +          chmod -R +w $out/nix-support || true
> +          rm -rf $out/nix-support
> +          # Create a fresh, fully writable directory for Nix's fixup hook
> +          mkdir -p $out/nix-support
> +        '';
> +      };

Hmm, I don't think I'd want to deal with multiple plugin directories just because of nix packages, sorry -- the way it currently is worked well for almost 20 years already :) And also worked without major issues in various other packaging systems including Homebrew or vcpkg which are rather specific about filesystem layout.

Multiple plugin directories mean having to handle various nasty cases that wouldn't happen otherwise, especially what to do when the same plugin is in multiple directories (and so which one should get a priority, what to do if loading one of them fails due to ABI mismatch or whatever, should it fall back to others, etc.), and all extra filesystem lookups and checks take time. The plugin system was originally (~2007) modelled after Qt's, and in their case I don't think they support this either, on the contrary they have (or at least used to have, in the Qt4 times) the plugin directory hardcoded to a specific location you cannot change at all.

> maybe a way to initialize `pluginDirectory` from an enviroment variable

In practice it shouldn't be needed to deal with the plugin directory manually either, what the library does is finding location of the `*.so` containing the plugin interface, and then looking for the plugins right next to it. So for example with

```
/random/path/to/somewhere/installed/nix/packages/lib/libMagnumTrade.so
```

importer plugins get discovered and loaded from

```
/random/path/to/somewhere/installed/nix/packages/lib/magnum/importers/
```

and similarly on other platforms, with various special cases for Windows or Apple app bundles, and deriving based on executable location instead of library location in case of static builds. None of this is needed to be known or understood by the user, the ability to override the plugin dir is mainly for testing purposes, such as when the plugins are still located in a build directory but the `*.so` lives in `/usr/lib`.
