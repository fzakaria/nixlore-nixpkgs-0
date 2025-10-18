From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 15:59:23 +0000
Message-ID: <452948.rc2442476505@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442441461@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442441461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442476505
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,18 +19,29 @@
> [...]
> +    let
> +      attrs = if lib.isFunction attrsOrFn then attrsOrFn finalAttrs else attrsOrFn;
> +      finalAttrs = attrs // {
> +        inherit finalPackage;
> +      };
> +      finalPackage = buildPythonPackage attrs;
> +    in
> +    finalPackage;

The tests need access to the final package, so I need a fixpoint of the package returned by `buildPythonPackage`.

A wrapper function allows getting that without an indentation changes.

The minimal wrapper function would look something like:
```nix
buildPythonPackage' = fn: lib.fix (self: buildPythonPackage (fn self));
```
or equivalently:
```nix
buildPythonPackage' =
  fn:
  let
    self = buildPythonPackage (fn self);
  in
  self;
```

I figured if I'm using such a wrapper function anyway, it'd be nice to also have access to attrs, so that I can drop the `let version in` without having to resort to `rec`.

If that's the only thing blocking this PR, I'm happy to drop the polyfill for a more minimal wrapper.
